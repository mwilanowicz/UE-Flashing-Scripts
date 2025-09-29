''' Program to unlock bootloader on all Android devices'''

# Filter lines that end with "fastboot" and extract the device ID
$devices = fastboot devices | Select-String "fastboot$" | ForEach-Object { ($_ -split "\s+")[0] }

# Time delay between each boot
$delaySeconds = 2

# Check if any devices are found
if ($devices.Count -eq 0) {
    Write-Host "No devices found in fastboot mode."
    exit
}

# Loop through each device
foreach ($device in $devices) {
    Write-Host "Unlocking bootloader in $device..."

    # Unlock bootloader on the current device
    fastboot -s $device flashing unlock

    # Check if the bootloader unlocking succeeded
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully unlocked bootloader on $device"
    } else {
        Write-Host "Failed to unlock bootloader on $device"
    }

    # Wait a bit before moving to the next device
    Start-Sleep -Seconds $delaySeconds
}
