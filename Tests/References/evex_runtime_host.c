#define _GNU_SOURCE
#include <cpuid.h>
#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <xmmintrin.h>

int evex_reference_gate(int needs_vl) {
    unsigned int a, b, c, d, lo, hi;
    if (__get_cpuid_max(0, 0) < 7 || !__get_cpuid(1, &a, &b, &c, &d)) return 0;
    if ((c & ((1u << 26) | (1u << 27) | (1u << 28))) != ((1u << 26) | (1u << 27) | (1u << 28))) return 0;
    __asm__ volatile ("xgetbv" : "=a"(lo), "=d"(hi) : "c"(0));
    if ((lo & 0xe6u) != 0xe6u) return 0;
    __cpuid_count(7, 0, a, b, c, d);
    return (b & (1u << 16)) != 0 && (!needs_vl || (b & (1u << 31)) != 0);
}

int evex_reference_run(const void *bytes, size_t count, void *context, int needs_vl) {
    typedef void (__attribute__((ms_abi)) *kernel_fn)(void *);
    unsigned int before, after;
    void *code;
    if (!evex_reference_gate(needs_vl)) return 1;
    if (!bytes || count == 0 || count > 4096 || !context) return 2;
    code = mmap(0, count, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (code == MAP_FAILED) return 3;
    memcpy(code, bytes, count);
    if (mprotect(code, count, PROT_READ | PROT_EXEC) != 0) {
        munmap(code, count);
        return 4;
    }
    before = _mm_getcsr();
    ((kernel_fn)code)(context);
    after = _mm_getcsr();
    _mm_setcsr(before);
    if (munmap(code, count) != 0) return 5;
    return before == after ? 0 : 6;
}

void *evex_reference_guard(size_t *page_size) {
    long page = sysconf(_SC_PAGESIZE);
    void *base;
    if (!page_size || page <= 0) return 0;
    *page_size = (size_t)page;
    base = mmap(0, (size_t)page * 2, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (base == MAP_FAILED) return 0;
    if (mprotect((char *)base + page, (size_t)page, PROT_NONE) != 0) {
        munmap(base, (size_t)page * 2);
        return 0;
    }
    return base;
}

int evex_reference_guard_free(void *base, size_t page_size) {
    return munmap(base, page_size * 2);
}

#include <signal.h>
#include <sys/wait.h>
#include <sys/resource.h>
#include <errno.h>

static uintptr_t fault_lower, fault_upper;

static void evex_expected_fault(int sig, siginfo_t *info, void *unused) {
    uintptr_t address = (uintptr_t)info->si_addr;
    (void)unused;
    _exit((sig == SIGSEGV || sig == SIGBUS) && address >= fault_lower && address < fault_upper ? 100 : 101);
}

int evex_reference_expect_fault(const void *bytes, size_t count, void *context, int needs_vl, uintptr_t lower, uintptr_t upper) {
    pid_t pid;
    int status;
    if (!evex_reference_gate(needs_vl)) return 1;
    if (!bytes || !count || !context || lower >= upper) return 2;
    pid = fork();
    if (pid < 0) return 3;
    if (pid == 0) {
        struct sigaction action = {0};
        struct rlimit limit = {0, 0};
        fault_lower = lower;
        fault_upper = upper;
        setrlimit(RLIMIT_CORE, &limit);
        action.sa_sigaction = evex_expected_fault;
        action.sa_flags = SA_SIGINFO;
        sigemptyset(&action.sa_mask);
        if (sigaction(SIGSEGV, &action, 0) || sigaction(SIGBUS, &action, 0)) _exit(102);
        status = evex_reference_run(bytes, count, context, needs_vl);
        _exit(status == 0 ? 103 : 104);
    }
    while (waitpid(pid, &status, 0) < 0) {
        if (errno != EINTR) return 4;
    }
    if (WIFEXITED(status) && WEXITSTATUS(status) == 100) return 0;
    if (WIFEXITED(status) && WEXITSTATUS(status) == 103) return 5;
    return 6;
}
