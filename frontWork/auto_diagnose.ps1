<#
auto_diagnose.ps1
Performs local checks: ensures XAMPP services, tests endpoints, and writes diagnostic log.
Run in PowerShell as Administrator: `.	ools\\auto_diagnose.ps1` or from project root.
#>

$root = Split-Path -Parent $MyInvocation.MyCommand.Definition
$log = Join-Path $root 'diag_log.txt'
"Auto-diagnose run: $(Get-Date -Format u)" | Out-File $log -Encoding utf8

function Log($msg) { $msg | Out-File $log -Append -Encoding utf8; Write-Host $msg }

Log "Checking Apache (port 80) and MySQL (port 3306)..."
$ports = netstat -aon | Select-String -Pattern ':80|:3306'
if ($ports) { Log $ports } else { Log "No listeners found for ports 80 or 3306 (service may be down)" }

# Create test_connection.php if missing (backup if exists)
$testFile = Join-Path $root 'test_connection.php'
if (Test-Path $testFile) { Log "Found existing test_connection.php" } else { Log "test_connection.php missing" }

# Test endpoints
$base = 'https://localhost/frontWork'
Log "Testing $base/test_connection.php"
try {
    $resp = Invoke-WebRequest -Uri "$base/test_connection.php" -UseBasicParsing -TimeoutSec 10
    Log "Status: $($resp.StatusCode)"
    Log "Body: $($resp.Content)"
} catch {
    Log "Failed to reach test_connection.php: $($_.Exception.Message)"
}

Log "Testing $base/db.php?action=getBuses"
try {
    $resp = Invoke-WebRequest -Uri "$base/db.php?action=getBuses" -UseBasicParsing -TimeoutSec 10
    Log "Status: $($resp.StatusCode)"
    Log "Body: $($resp.Content)"
} catch {
    Log "Failed to reach db.php: $($_.Exception.Message)"
}

Log "Diagnostics complete. See diag_log.txt in project root." 
