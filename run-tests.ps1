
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
    $masterSqlFile = Join-Path (Join-Path $projectRoot "sql") "run_all_tests.sql"

    $psqlArguments = @(
        "-X",
        "-v", "ON_ERROR_STOP=1",
        "-h", "localhost",
        "-U", "postgres",
        "-d", "qa_ecommerce_test",
        "-f", $masterSqlFile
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
# ============================================
# ANALYZE TEST RESULTS
# ============================================

$logContent = Get-Content -Path $logPath -Raw

# Identify successful tests
$passMatches = [regex]::Matches(
    $logContent,
    'DB-(\d{3})\s+PASS:'
)

$passIds = @(
    $passMatches |
        ForEach-Object { $_.Groups[1].Value } |
        Sort-Object -Unique
)

# Identify failed tests
$failMatches = [regex]::Matches(
    $logContent,
    'DB-(\d{3})\s+FAIL:'
)

$failedIds = @(
    $failMatches |
        ForEach-Object { $_.Groups[1].Value } |
        Sort-Object -Unique
)

$passCount = $passIds.Count
$failedCount = $failedIds.Count

# Identify tests that did not execute
$expectedIds = @(1..29 | ForEach-Object { '{0:D3}' -f $_ })

$notExecutedIds = @(
    $expectedIds | Where-Object {
        $_ -notin $passIds -and $_ -notin $failedIds
    }
)

# Determine overall test result
if (
    $psqlExitCode -eq 0 -and
    $failedCount -eq 0 -and
    $notExecutedIds.Count -eq 0
) {
    $result = "PASS"
    $summary = "RESULT: PASS | Passed: $passCount/29 | Failed: 0"
}
else {
    $result = "FAIL"

    if ($failedCount -gt 0) {
        $failedList = (
            $failedIds |
            ForEach-Object { "DB-$_" }
        ) -join ", "

        $failureDescription = "Failed IDs: $failedList"
    }
    elseif ($psqlExitCode -ne 0) {
        $failureDescription = "SQL execution error; test ID not identified"
    }
    else {
        $failureDescription = "Missing test results"
    }

    $summary = "RESULT: FAIL | Passed: $passCount/29 | Failed: $failedCount | $failureDescription"

    if ($notExecutedIds.Count -gt 0) {
        $summary += " | Not executed: $($notExecutedIds.Count)"
    }
}

# ============================================
# FINAL TEST REPORT
# ============================================

# Save summary in execution log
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

# Return a failure status when tests fail
if ($result -eq "FAIL") {
    throw "The automated database test suite did not pass."
}
