$ErrorActionPreference = 'Stop'
$root = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$output = Join-Path $root 'build\A2Probe'
$oracle = Join-Path $root 'Bin\Win64\Release\Tools\NativeAsmDecoderOracle.exe'
$dataPath = Join-Path $root 'Tools\a2_descriptor_probe_cases.json'
$corpus = Join-Path $output 'a2_probe_runtime.tsv'
$diagnostics = Join-Path $output 'a2_oracle_diagnostics.tsv'
$console = Join-Path $output 'a2_oracle_console.log'
$report = Join-Path $output 'A2_RESULT.md'
$csv = Join-Path $output 'a2_probe_results.csv'

try {
    if (-not (Test-Path -LiteralPath $oracle -PathType Leaf)) { throw "Win64 Release Oracle fehlt: $oracle" }
    if (-not (Test-Path -LiteralPath $dataPath -PathType Leaf)) { throw "A2-Referenzen fehlen: $dataPath" }
    $data = Get-Content -LiteralPath $dataPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($data.version -ne 1 -or $data.mode -ne 'x86-32' -or $data.positive.Count -ne 206 -or $data.negative.Count -ne 164) { throw 'Unexpected A2 reference version or count' }
    New-Item -ItemType Directory -Path $output -Force | Out-Null
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $lines.Add('# NativeASM A2 temporary descriptor probe; not the canonical oracle corpus')
    $lines.Add('# mode|p/n|family|hex|mnemonic|capstone_size|capstone_mnemonic|capstone_operands')
    foreach ($c in $data.positive) { $lines.Add(('32|p|a2_{0}|{1}|{2}|{3}|{4}|{5}' -f $c.database.ToLowerInvariant(), $c.hex.ToLowerInvariant(), $c.mnemonic, $c.capstone_size, $c.capstone_mnemonic, $c.capstone_operands)) }
    foreach ($c in $data.negative) { $lines.Add(('32|n|a2_{0}|{1}|-|0|-|-' -f $c.database.ToLowerInvariant(), $c.hex.ToLowerInvariant())) }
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
    if (-not $counts.Success -or ([int]$counts.Groups[1].Value + [int]$counts.Groups[2].Value) -ne 370) { throw "Oracle-Ausgabe unvollstaendig: $console" }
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
            $expected = if ($kind -eq 'p') { $c.mnemonic } else { 'db' }
            $results.Add([pscustomobject]@{ kind = $kind; id = $c.id; database = $c.database; asm = $assembly; hex = $hex; expected = $expected; status = $status; native = $native; operand_unresolved = $unresolved.ContainsKey($hex) })
        }
    }
    $results | Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8
    $passed = @($results | Where-Object { $_.status -eq 'pass' }).Count
    $reportLines = New-Object 'System.Collections.Generic.List[string]'
    $reportLines.Add('# NativeASM A2: aktive x86-32-Descriptorprobe')
    $reportLines.Add('')
    $reportLines.Add("Positivfaelle: 206; Negativfaelle: 164; insgesamt 370.")
    $reportLines.Add("Passed: $passed; failed: $(370 - $passed); unresolved operand comparisons: $($unresolved.Count).")
    $reportLines.Add('')
    $reportLines.Add('## Auswertung je Datenbank')
    $reportLines.Add('')
    $reportLines.Add('| DB | Passed | Failed |')
    $reportLines.Add('|---|---:|---:|')
    foreach ($name in @('Core', 'SIMD', 'AVX')) {
        $group = @($results | Where-Object { $_.database -eq $name })
        $ok = @($group | Where-Object { $_.status -eq 'pass' }).Count
        $reportLines.Add("| $name | $ok | $($group.Count - $ok) |")
    }
    $reportLines.Add('')
    $reportLines.Add('## Fehlgeschlagene Formen')
    $reportLines.Add('')
    $reportLines.Add('| DB | Type | Assembly | Bytes | Result | NativeASM |')
    $reportLines.Add('|---|---|---|---|---|---|')
    foreach ($case in ($results | Where-Object { $_.status -ne 'pass' })) { $reportLines.Add('| {0} | {1} | `{2}` | `{3}` | {4} | `{5}` |' -f $case.database, $case.kind, $case.asm, $case.hex, $case.status, $case.native) }
    if ($passed -eq 370) { $reportLines.Add('| - | - | - | - | All probes passed | - |') }
    $reportLines.Add('')
    $reportLines.Add('The temporary probe corpus exists only under `build/A2Probe`; the probe run does not change the canonical Oracle corpus.')
    [System.IO.File]::WriteAllText($report, ([string]::Join("`n", $reportLines) + "`n"), $utf8)
    Write-Host "A2: $passed/370 passed. Report: $report"
    if ($passed -ne 370) { exit 2 }
    exit 0
} catch {
    Write-Error $_
    exit 1
}
