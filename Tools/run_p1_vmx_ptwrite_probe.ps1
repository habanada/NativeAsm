$ErrorActionPreference = 'Stop'
$root = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$output = Join-Path $root 'build\P1VmxPtwriteProbe'
$oracle = Join-Path $root 'Bin\Win64\Release\Tools\NativeAsmDecoderOracle.exe'
$dataPath = Join-Path $root 'Tools\vmx_ptwrite_probe_cases.json'
$corpus = Join-Path $output 'p1_probe_runtime.tsv'
$diagnostics = Join-Path $output 'p1_oracle_diagnostics.tsv'
$console = Join-Path $output 'p1_oracle_console.log'
$csv = Join-Path $output 'p1_probe_results.csv'
$report = Join-Path $output 'P1_RESULT.md'
try {
    if (-not (Test-Path -LiteralPath $oracle -PathType Leaf)) { throw "Release Oracle fehlt: $oracle" }
    if (-not (Test-Path -LiteralPath $dataPath -PathType Leaf)) { throw "P1-Referenzen fehlen: $dataPath" }
    $data = Get-Content -LiteralPath $dataPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($data.version -ne 1 -or $data.positive.Count -ne 28 -or $data.negative.Count -ne 22) { throw 'Unerwarteter P1-Referenzstand' }
    New-Item -ItemType Directory -Path $output -Force | Out-Null
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $lines.Add('# NativeASM P1 temporary VMX/PTWRITE positive and truncation probe')
    $lines.Add('# mode|p/n|family|hex|mnemonic|capstone_size|capstone_mnemonic|capstone_operands')
    foreach ($c in $data.positive) {
        if ($c.size -ne ($c.hex.Length / 2) -or $c.mode -notin @(32,64)) { throw "Ungueltiger P1-Positivfall: $($c.asm)" }
        $lines.Add(('{0}|p|p1_{1}|{2}|{3}|0|-|-' -f $c.mode, $c.family, $c.hex, $c.mnemonic))
    }
    foreach ($c in $data.negative) {
        if ($c.mode -notin @(32,64)) { throw "Ungueltiger P1-Negativfall: $($c.hex)" }
        $lines.Add(('{0}|n|p1_{1}|{2}|-|0|-|-' -f $c.mode, $c.family, $c.hex))
    }
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($corpus, ([string]::Join("`n", $lines) + "`n"), $utf8)
    Push-Location $root
    try {
        & $oracle "--corpus=$corpus" '--mode=both' '--log-filter=diagnostic' '--maxlog=10000' "--log=$diagnostics" 2>&1 | Out-File -LiteralPath $console -Encoding UTF8
        $exit = $LASTEXITCODE
    } finally { Pop-Location }
    if ($exit -ne 0 -and $exit -ne 2) { throw "Oracle call failed (Exit $exit): $console" }
    $log = Get-Content -LiteralPath $console -Raw -Encoding UTF8
    $matches = [regex]::Matches($log, 'native_expectations:\s+pass=(\d+)\s+fail=(\d+)')
    $passed = 0
    $failed = 0
    foreach ($match in $matches) { $passed += [int]$match.Groups[1].Value; $failed += [int]$match.Groups[2].Value }
    if ($matches.Count -ne 2 -or ($passed + $failed) -ne 50) { throw "Unvollstaendige Oracle-Ausgabe: $console" }
    $failures = @{}
    if (Test-Path -LiteralPath $diagnostics) {
        foreach ($line in (Get-Content -LiteralPath $diagnostics -Encoding UTF8)) {
            $fields = $line -split "`t"
            if ($fields.Count -ge 5 -and $fields[2] -eq 'NATIVE_EXPECTATION') {
                $key = '{0}:{1}' -f $fields[0], $fields[3].ToLowerInvariant()
                $failures[$key] = $fields[4]
            }
        }
    }
    if ($failures.Count -ne $failed) { throw 'Oracle failure count and diagnostic entries do not match' }
    $results = New-Object 'System.Collections.Generic.List[object]'
    foreach ($kind in @('p','n')) {
        $cases = if ($kind -eq 'p') { $data.positive } else { $data.negative }
        foreach ($c in $cases) {
            $key = '{0}:{1}' -f $c.mode, $c.hex.ToLowerInvariant()
            $native = if ($failures.ContainsKey($key)) { [string]$failures[$key] } else { '' }
            $status = if ($native -eq '') { 'pass' } elseif ($kind -eq 'n') { 'accepted_negative' } elseif ($native -eq 'db') { 'data_fallback' } elseif ($native -notmatch ('\bsize={0}\b' -f $c.size)) { 'wrong_length' } else { 'wrong_mnemonic' }
            $results.Add([pscustomobject]@{ mode=$c.mode; family=$c.family; kind=$kind; asm=$(if ($kind -eq 'p') { $c.asm } else { '-' }); hex=$c.hex; expected=$(if ($kind -eq 'p') { $c.mnemonic } else { 'db' }); status=$status; native=$native })
        }
    }
    $results | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
    $reportLines = New-Object 'System.Collections.Generic.List[string]'
    $reportLines.Add('# NativeASM P1: VMX and PTWRITE on x86-32/x86-64')
    $reportLines.Add('')
    $reportLines.Add('GNU-as/objdump-validierte Positivformen: 28; Truncation-Referenzen: 22; Gesamt: 50.')
    $reportLines.Add('Davon sind 5 Positivformen bewusst bereits im migrierten kanonischen Oracle enthalten.')
    $reportLines.Add("Run result: $passed/50 passed; $failed failed.")
    $reportLines.Add('')
    $reportLines.Add('| Mode | Family | Positive | Negative | Passed | Failed |')
    $reportLines.Add('|---|---|---:|---:|---:|---:|')
    foreach ($mode in @(32,64)) {
        foreach ($family in @('vmx','ptwrite')) {
            $items = @($results | Where-Object { $_.mode -eq $mode -and $_.family -eq $family })
            $pos = @($items | Where-Object { $_.kind -eq 'p' }).Count
            $neg = $items.Count - $pos
            $ok = @($items | Where-Object { $_.status -eq 'pass' }).Count
            $reportLines.Add("| $mode | $family | $pos | $neg | $ok | $($items.Count - $ok) |")
        }
    }
    $reportLines.Add('')
    $reportLines.Add('## Abweichungen')
    $reportLines.Add('')
    $reportLines.Add('| Mode | Family | Form | Bytes | Result | NativeASM |')
    $reportLines.Add('|---|---|---|---|---|---|')
    foreach ($c in ($results | Where-Object { $_.status -ne 'pass' })) {
        $reportLines.Add(('| {0} | {1} | `{2}` | `{3}` | {4} | `{5}` |' -f @($c.mode,$c.family,$c.asm,$c.hex,$c.status,$c.native)))
    }
    if ($failed -eq 0) { $reportLines.Add('| - | - | All references passed | - | pass | - |') }
    [System.IO.File]::WriteAllText($report, ([string]::Join("`n", $reportLines) + "`n"), $utf8)
    Write-Host "P1: $passed/50 passed, $failed findings. Report: $report"
    exit 0
} catch {
    Write-Error $_
    exit 1
}
