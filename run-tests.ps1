
# ============================================
# QA DATABASE TESTING PROJECT
# AUTOMATED TEST RUNNER
# ============================================

$ErrorActionPreference = "Continue"

# Project directories
$projectRoot = $PSScriptRoot
$logDirectory = Join-Path $projectRoot "test-results"

# Create log directory if necessary
New-Item -ItemType Directory -Force -Path $logDirectory |
    Out-Null

# Generate timestamped log filename
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$logPath = Join-Path $logDirectory "test_run_$timestamp.log"

Write-Host ""
Write-Host "========================================"
Write-Host "POSTGRESQL QA AUTOMATED TEST RUNNER"
Write-Host "========================================"

# Always run from the project directory.
# This ensures relative SQL file paths work.
Push-Location $projectRoot

try {
    $psqlArguments = @(
        "-X",
        "-v", "ON_ERROR_STOP=1",
        "-U", "postgres",
        "-d", "qa_ecommerce_test",
        "-f", ".\sql\run_all_tests.sql"
    )

    Write-Host ""
    Write-Host "Executing SQL test suite..."
    Write-Host "Log file: $logPath"
    Write-Host ""

    # Execute tests and save output to the log
    & psql @psqlArguments 2>&1 |
        Tee-Object -FilePath $logPath

    # Capture PostgreSQL exit code
    $psqlExitCode = $LASTEXITCODE
}
finally {
    Pop-Location
}

# Count unique test IDs, even when log messages span multiple lines
$logContent = Get-Content -Path $logPath -Raw

$passMatches = [regex]::Matches(
    $logContent,
    'DB-(\d{3})\s*PASS:'
)

$passIds = @(
    $passMatches |
        ForEach-Object { $_.Groups[1].Value } |
        Sort-Object -Unique
)

$passCount = $passIds.Count

# Verify that every expected test ID is present
$expectedIds = @(1..29 | ForEach-Object { '{0:D3}' -f $_ })

$missingIds = @(
    $expectedIds | Where-Object { $_ -notin $passIds }
)

# Determine overall test result
if ($psqlExitCode -eq 0 -and $missingIds.Count -eq 0) {
    $result = "PASS"
    $summary = "RESULT: PASS | Passed: $passCount/29 | Failed: 0"
}
else {
    $result = "FAIL"
    $summary = "RESULT: FAIL | Passed: $passCount/29 | Review log for errors."
}

# Append summary to execution log
Add-Content -Path $logPath -Value ""
Add-Content -Path $logPath -Value $summary

Write-Host ""
Write-Host "========================================"

if ($result -eq "PASS") {
    Write-Host $summary -ForegroundColor Green
}
else {
    Write-Host $summary -ForegroundColor Red
}

Write-Host "Execution log: $logPath"
Write-Host "========================================"

# Report a failure without closing PowerShell
if ($result -eq "FAIL") {
    throw "The automated database test suite did not pass."
}
