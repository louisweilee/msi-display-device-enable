$ErrorActionPreference = 'SilentlyContinue'

$pattern = 'USB\VID_0DB0&PID_7881&MI_00*'

$device = Get-PnpDevice | Where-Object {
    $_.FriendlyName -eq 'MSI Display Device' -and
    $_.Class -eq 'Display' -and
    $_.InstanceId -like $pattern
} | Select-Object -First 1

if (-not $device) {
    Write-Host "MSI Display Device not found."
    exit 1
}

if ($device.Status -ne 'OK') {
    pnputil /enable-device "$($device.InstanceId)" | Out-Null
    Start-Sleep -Seconds 2

    $check = Get-PnpDevice -InstanceId $device.InstanceId

    if ($check.Status -eq 'OK') {
        Write-Host "MSI Display Device has been enabled."
        exit 0
    }
    else {
        Write-Host "Enable failed. Current status: $($check.Status)"
        exit 2
    }
}

pnputil /disable-device "$($device.InstanceId)" | Out-Null
Start-Sleep -Seconds 2
pnputil /enable-device "$($device.InstanceId)" | Out-Null
Start-Sleep -Seconds 2

$check = Get-PnpDevice -InstanceId $device.InstanceId

if ($check.Status -eq 'OK') {
    Write-Host "MSI Display Device has been reset."
    exit 0
}
else {
    Write-Host "Reset finished. Current status: $($check.Status)"
    exit 2
}
