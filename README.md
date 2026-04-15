# MSI Display Device Enable Utility

A small recovery utility for MSI graphics cards with an onboard display device exposed through Windows as `MSI Display Device`.

This script checks whether the MSI display device is currently disabled and, if so, attempts to enable it again.

## Symptoms

This utility is intended for systems where the onboard display on the graphics card turns black or stops functioning because the related Windows device becomes disabled.

Typical signs include:

- The onboard display goes black
- The device appears in Windows as `MSI Display Device`
- The device status is `Disabled`
- `pnputil` or Device Manager shows that the MSI display device is not enabled

## Root cause

On affected systems, the problem is not necessarily a GPU core failure.

The issue can occur when the MSI onboard display device exposed through USB is present in Windows but ends up in a disabled state. In that case, the onboard display may remain black until the device is enabled again.

## Solution

This project provides a simple recovery method:

1. Detect `MSI Display Device`
2. Verify that it matches the expected MSI USB display device pattern
3. Check whether the device is disabled
4. Re-enable the device with `pnputil /enable-device`
## Important compatibility note

This utility does **not** hardcode a full per-machine USB instance ID, but it also should **not** be described as universally compatible with every card of the same model.

It currently matches devices using all of the following conditions:

- `FriendlyName = MSI Display Device`
- `Class = Display`
- `InstanceId like USB\VID_0DB0&PID_7881&MI_00*`

That means it is intended for systems that expose the onboard MSI display through the same MSI USB display device pattern.

If another card, firmware revision, driver package, or regional variant uses a different hardware ID, interface ID, or device name, this script may not match that system.

## Included files

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`

## What the script does

- Searches for `MSI Display Device`
- Confirms that the device belongs to the expected display class and USB device pattern
- Checks whether the device is disabled
- Runs `pnputil /enable-device` only for the matched device

## Usage

1. Put both files in the same folder.
2. Run `run-msi-display-device-enable.bat`.

## Notes

- This is an unofficial community utility.
- It is meant for systems where the MSI onboard display device appears in Windows as `MSI Display Device`.
- Use it at your own risk.

