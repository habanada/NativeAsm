$ErrorActionPreference = 'Stop'
$root = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$output = Join-Path $root 'build\A3Probe'
$oracle = Join-Path $root 'Bin\Win64\Release\Tools\NativeAsmDecoderOracle.exe'
$dataPath = Join-Path $root 'Tools\a3_evex_probe_cases.json'
$corpus = Join-Path $output 'a3_probe_runtime.tsv'
$diagnostics = Join-Path $output 'a3_oracle_diagnostics.tsv'
$console = Join-Path $output 'a3_oracle_console.log'
$report = Join-Path $output 'A3_RESULT.md'
$csv = Join-Path $output 'a3_probe_results.csv'
$groups = @('fp', 'int', 'bw', 'perm', 'fma', 'mask', 'modern', 'mem', 'imm', 'complex')
try {
    if (-not (Test-Path -LiteralPath $oracle -PathType Leaf)) { throw "Win64 Release Oracle fehlt: $oracle" }
    if (-not (Test-Path -LiteralPath $dataPath -PathType Leaf)) { throw "A3-Referenzen fehlen: $dataPath" }
    $data = Get-Content -LiteralPath $dataPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($data.version -ne 1 -or $data.mode -ne 'x86-32' -or $data.family -ne 'a3_evex_probe' -or $data.positive.Count -ne 443 -or $data.negative.Count -ne 443) { throw 'Unexpected A3 reference version or count' }
    if (@($data.positive | Select-Object -ExpandProperty mnemonic -Unique).Count -ne 153) { throw 'Unerwartete A3-Mnemonic-Anzahl' }
    New-Item -ItemType Directory -Path $output -Force | Out-Null
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $lines.Add('# NativeASM A3 temporary x86-32 EVEX probe; not the canonical oracle corpus')
    $lines.Add('# mode|p/n|family|hex|mnemonic|capstone_size|capstone_mnemonic|capstone_operands')
    foreach ($c in $data.positive) {
        if ($groups -notcontains $c.group -or $c.capstone_size -ne ($c.hex.Length / 2) -or $c.capstone_mnemonic -ne $c.mnemonic) { throw "Ungueltiger A3-Positivfall: $($c.id)" }
        $lines.Add(('32|p|a3_{0}|{1}|{2}|{3}|{4}|{5}' -f $c.group, $c.hex, $c.mnemonic, $c.capstone_size, $c.capstone_mnemonic, $c.capstone_operands))
    }
    foreach ($c in $data.negative) {
        if ($groups -notcontains $c.group -or $c.reason -ne 'truncated_instruction') { throw "Ungueltiger A3-Negativfall: $($c.id)" }
        $lines.Add(('32|n|a3_{0}|{1}|-|0|-|-' -f $c.group, $c.hex))
    }
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($corpus, ([string]::Join("`n", $lines) + "`n"), $utf8)
    Push-Location $root
    try {
        & $oracle "--corpus=$corpus" '--mode=32' '--log-filter=diagnostic' '--maxlog=10000' "--log=$diagnostics" 2>&1 | Out-File -LiteralPath $console -Encoding UTF8
        $exit = $LASTEXITCODE
    } finally { Pop-Location }
    if ($exit -ne 0 -and $exit -ne 2) { throw "Oracle call failed (Exit $exit): $console" }
    $log = Get-Content -LiteralPath $console -Raw -Encoding UTF8
    $counts = [regex]::Match($log, 'native_expectations:\s+pass=(\d+)\s+fail=(\d+)')
    if (-not $counts.Success -or ([int]$counts.Groups[1].Value + [int]$counts.Groups[2].Value) -ne 886) { throw "Oracle-Ausgabe unvollstaendig: $console" }
    $failures = @{}
    $unresolved = @{}
    if (Test-Path -LiteralPath $diagnostics) {
        foreach ($line in (Get-Content -LiteralPath $diagnostics -Encoding UTF8)) {
            $fields = $line -split "`t"
            if ($fields.Count -lt 6 -or $fields[0] -ne '32') { continue }
            $hex = $fields[3].ToLowerInvariant()
            if ($fields[2] -eq 'NATIVE_EXPECTATION') { $failures[$hex] = $fields[4] }
            if ($fields[2] -eq 'OPERANDS_UNRESOLVED') { $unresolved[$hex] = $true }
        }
    }
    if ($failures.Count -ne [int]$counts.Groups[2].Value) { throw "Oracle failure count and diagnostics differ: $console" }
    $results = New-Object 'System.Collections.Generic.List[object]'
    foreach ($kind in @('p', 'n')) {
        $cases = if ($kind -eq 'p') { $data.positive } else { $data.negative }
        foreach ($c in $cases) {
            $hex = $c.hex.ToLowerInvariant()
            $native = if ($failures.ContainsKey($hex)) { [string]$failures[$hex] } else { '' }
            $status = 'pass'
            if ($native -ne '') {
                if ($kind -eq 'n') { $status = 'accepted_negative' }
                elseif ($native -eq 'db') { $status = 'data_fallback' }
                elseif ($native -notmatch ('\bsize={0}\b' -f ($hex.Length / 2))) { $status = 'wrong_length' }
                else { $status = 'wrong_mnemonic' }
            }
            $assembly = if ($kind -eq 'p') { $c.asm } else { $c.source_asm }
            $results.Add([pscustomobject]@{ kind = $kind; id = $c.id; group = $c.group; asm = $assembly; hex = $hex; expected = $(if ($kind -eq 'p') { $c.mnemonic } else { 'db' }); status = $status; native = $native; operand_unresolved = $unresolved.ContainsKey($hex) })
        }
    }
    $results | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
    $passed = @($results | Where-Object { $_.status -eq 'pass' }).Count
    $reportLines = New-Object 'System.Collections.Generic.List[string]'
    $reportLines.Add('# NativeASM A3: aktive x86-32 EVEX-/AVX-512-Probe')
    $reportLines.Add('')
    $reportLines.Add('Positivfaelle: 443; abgeschnittene Negativfaelle: 443; insgesamt: 886; 153 Mnemonics.')
    $reportLines.Add("Passed: $passed; failed: $(886 - $passed); unresolved operand texts: $($unresolved.Count).")
    $reportLines.Add('')
    $reportLines.Add('## Auswertung je Instruktionsgruppe')
    $reportLines.Add('')
    $reportLines.Add('| Group | Positive | Negative | Passed | Failed |')
    $reportLines.Add('|---|---:|---:|---:|---:|')
    foreach ($group in $groups) {
        $records = @($results | Where-Object { $_.group -eq $group })
        $ok = @($records | Where-Object { $_.status -eq 'pass' }).Count
        $pos = @($records | Where-Object { $_.kind -eq 'p' }).Count
        $neg = $records.Count - $pos
        $reportLines.Add("| $group | $pos | $neg | $ok | $($records.Count - $ok) |")
    }
    $reportLines.Add('')
    $reportLines.Add('## Fehlgeschlagene Formen')
    $reportLines.Add('')
    $reportLines.Add('| Group | Type | Assembly | Bytes | Result | NativeASM |')
    $reportLines.Add('|---|---|---|---|---|---|')
    foreach ($case in ($results | Where-Object { $_.status -ne 'pass' })) {
        $reportRow = '| {0} | {1} | `{2}` | `{3}` | {4} | `{5}` |' -f @($case.group, $case.kind, $case.asm, $case.hex, $case.status, $case.native)
        $reportLines.Add($reportRow)
    }
    if ($passed -eq 886) { $reportLines.Add('| - | - | - | - | All probes passed | - |') }
    $reportLines.Add('')
    $reportLines.Add('The A3 probe measures the existing Windows decoder without changing files of the canonical Oracle corpus or the DUnitX tests. An expected Oracle exit code 2 is treated as a measurement result.')
    $reportLines.Add('')
    [System.IO.File]::WriteAllText($report, ([string]::Join("`n", $reportLines) + "`n"), $utf8)
    Write-Host "A3: $passed/886 passed, $(886 - $passed) findings. Report: $report"
    exit 0
} catch {
    Write-Error $_
    exit 1
}
