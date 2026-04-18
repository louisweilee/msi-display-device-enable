$ErrorActionPreference = 'Stop'

$MMT = Join-Path $PSScriptRoot 'MultiMonitorTool.exe'
if (-not (Test-Path $MMT)) {
    Write-Host 'MultiMonitorTool.exe not found in the same folder.'
    exit 1
}

$usbMonitor = Get-PnpDevice | Where-Object {
    ($_.Class -eq 'Monitor') -and
    (
        $_.FriendlyName -like '*USB Display*' -or
        $_.InstanceId -like 'DISPLAY\AIC010E*'
    )
} | Select-Object -First 1

if (-not $usbMonitor -or $usbMonitor.Status -ne 'OK') {
    if ($usbMonitor) {
        pnputil /remove-device "$($usbMonitor.InstanceId)" | Out-Null
        Start-Sleep -Seconds 2
    }
    pnputil /scan-devices | Out-Null
    Start-Sleep -Seconds 4
}

$csv = Join-Path $env:TEMP 'mmt-current.csv'
& $MMT /scomma $csv | Out-Null
Start-Sleep -Milliseconds 500
$monitors = Import-Csv $csv

$usbDisplay = $monitors | Where-Object {
    $_.'Monitor Name' -eq 'USB Display' -or
    $_.'Monitor String' -eq 'Generic PnP Monitor' -and $_.'Short Monitor ID' -eq 'AIC010E' -or
    $_.'Short Monitor ID' -eq 'AIC010E'
} | Select-Object -First 1

$originalPrimary = $monitors | Where-Object { $_.Primary -eq 'Yes' } | Select-Object -First 1

if (-not $usbDisplay) {
    Write-Host 'USB Display not found in MultiMonitorTool.'
    exit 2
}

if (-not $originalPrimary) {
    Write-Host 'Original primary monitor not found.'
    exit 3
}

if ($usbDisplay.Name -eq $originalPrimary.Name) {
    Write-Host 'USB Display is already the primary monitor.'
    exit 0
}

& $MMT /SetPrimary $usbDisplay.Name | Out-Null
Start-Sleep -Seconds 3
& $MMT /SetPrimary $originalPrimary.Name | Out-Null
Start-Sleep -Seconds 2

Write-Host 'USB Display was toggled as primary and the original primary monitor was restored.'
Write-Host ('USB Display: ' + $usbDisplay.Name)
Write-Host ('Original Primary: ' + $originalPrimary.Name)
exit 0
