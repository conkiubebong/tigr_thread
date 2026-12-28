# Builds and runs the Windows tests.
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai PATH]
param([string]$Daomai = $(if ($env:DAOMAI) { $env:DAOMAI } else { 'daomai' }))
$root = Split-Path -Parent $PSScriptRoot
if ($env:OS -ne 'Windows_NT') { Write-Host 'skipped: the smoke test covers Windows only'; exit 0 }
foreach ($name in 'test_smoke', 'test_group') {
    $exe = Join-Path ([IO.Path]::GetTempPath()) "tigr_thread-$name.exe"
    & $Daomai build (Join-Path $root "tests\$name.tg") --path $root -o $exe
    if ($LASTEXITCODE -ne 0) { exit 1 }
    & $exe
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $name"; exit 1 }
}
Write-Host 'all tigr_thread tests passed'
