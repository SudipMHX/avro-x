# Avro X Automated QA & Regression Verification Script
# Verifies compiled Win64/Win32 binaries, runtime startup, IPC commands, memory footprint, and Windows speech baselines.

param(
    [string]$BuildDir = (Join-Path $PSScriptRoot "..\build")
)

$ErrorActionPreference = "Stop"
$passed = 0
$failed = 0

function Check($name, [scriptblock]$test) {
    try {
        $res = & $test
        if ($res) {
            Write-Host "[PASS] $name" -ForegroundColor Green
            $script:passed++
        } else {
            Write-Host "[FAIL] $name" -ForegroundColor Red
            $script:failed++
        }
    } catch {
        Write-Host "[FAIL] $name -> $($_.Exception.Message)" -ForegroundColor Red
        $script:failed++
    }
}

Write-Host "=== 1. Build Artifacts Verification ==="
$expected = @(
    "Avro Keyboard.exe",
    "AvroSpell.dll",
    "Avro Spell Checker.exe",
    "Layout Editor.exe",
    "Skin Designer.exe",
    "Unicode to Bijoy.exe"
)
foreach ($bin in $expected) {
    $path = Join-Path $BuildDir $bin
    Check "Binary exists and valid PE: $bin" {
        if (-not (Test-Path $path)) { return $false }
        $bytes = [System.IO.File]::ReadAllBytes($path)
        $pe = [BitConverter]::ToInt32($bytes, 0x3C)
        $magic = [BitConverter]::ToUInt16($bytes, $pe + 24)
        return ($magic -eq 0x20B -or $magic -eq 0x10B)
    }
}

Write-Host "`n=== 2. Runtime Launch, IPC & Memory Check ==="
Get-Process | Where-Object { $_.ProcessName -match 'Avro' } | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 400

$exe = Join-Path $BuildDir "Avro Keyboard.exe"
$proc = Start-Process $exe -PassThru
Start-Sleep -Seconds 3
$proc.Refresh()

Check "Avro Keyboard.exe stays running and responsive" { (-not $proc.HasExited) -and $proc.Responding }
Check "Working set memory <= 200 MB at idle" {
    $wsMB = [math]::Round($proc.WorkingSet64 / 1MB, 2)
    Write-Host "       Measured WS: $wsMB MB"
    return ($wsMB -gt 10 -and $wsMB -le 200)
}

Check "CLI IPC 'dashboard' succeeds" {
    $p2 = Start-Process $exe -ArgumentList "dashboard" -PassThru -Wait
    return ($p2.ExitCode -eq 0)
}
Check "CLI IPC 'voice' succeeds" {
    $p2 = Start-Process $exe -ArgumentList "voice" -PassThru -Wait
    return ($p2.ExitCode -eq 0)
}
Check "CLI IPC 'toggle' succeeds" {
    $p2 = Start-Process $exe -ArgumentList "toggle" -PassThru -Wait
    return ($p2.ExitCode -eq 0)
}

Start-Sleep -Milliseconds 500
Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue

Write-Host "`n=== 3. Windows Speech Baseline Verification ==="
Check "Windows SAPI en-US recognizer available" {
    Add-Type -AssemblyName System.Speech
    $list = [System.Speech.Recognition.SpeechRecognitionEngine]::InstalledRecognizers()
    return ($list | Where-Object { $_.Culture.Name -eq 'en-US' }).Count -ge 1
}

Write-Host "`nSummary: $passed passed, $failed failed."
if ($failed -gt 0) { exit 1 }
