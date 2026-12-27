.intel_syntax noprefix
.text
.global runtime_setup, runtime_setup_end, runtime_finish, runtime_finish_end
.global runtime_load_vectors, runtime_load_vectors_end, runtime_store_vector, runtime_store_vector_end
.global runtime_load_mask, runtime_load_mask_end, runtime_store_mask, runtime_store_mask_end
.global mxcsr_save, mxcsr_save_end, mxcsr_restore, mxcsr_restore_end
runtime_setup:
    stmxcsr dword ptr [rcx + 332]
    ldmxcsr dword ptr [rcx + 328]
runtime_load_vectors:
    vmovups zmm0, zmmword ptr [rcx + 128]
    vmovups zmm1, zmmword ptr [rcx]
    vmovups zmm2, zmmword ptr [rcx + 64]
    vmovups zmm3, zmmword ptr [rcx + 192]
runtime_load_vectors_end:
    mov eax, dword ptr [rcx + 320]
runtime_load_mask:
    kmovw k1, eax
runtime_load_mask_end:
    mov rdx, qword ptr [rcx + 344]
runtime_setup_end:
runtime_finish:
runtime_store_vector:
    vmovups zmmword ptr [rcx + 256], zmm0
runtime_store_vector_end:
runtime_store_mask:
    kmovw eax, k1
runtime_store_mask_end:
    mov dword ptr [rcx + 324], eax
    stmxcsr dword ptr [rcx + 336]
    ldmxcsr dword ptr [rcx + 332]
    stmxcsr dword ptr [rcx + 340]
    vzeroupper
    ret
runtime_finish_end:
mxcsr_save:
    stmxcsr dword ptr [rcx]
    ret
mxcsr_save_end:
mxcsr_restore:
    ldmxcsr dword ptr [rcx]
    ret
mxcsr_restore_end:
