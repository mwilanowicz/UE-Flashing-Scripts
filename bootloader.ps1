''' Program to reboot into bootloader all Android devices '''

# Filter lines that end with "device" and extract the device ID
$devices = adb devices | Select-String "device$" | ForEach-Object { ($_ -split "`t")[0] }
#    adb devices -> lists all connected devices
#    Select-String "device$" -> select lines that end with "device"
#    ForEach-Object { ($_ -split "t")[0] }` -> splits each line and extracts the device ID


# Loop through each device
foreach ($device in $devices) {
    Write-Host "Rebooting into bootloader $device..."

    # Install the APK on the current device
    adb -s $device reboot bootloader 

    # Check if the reboot succeeded
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully rebooted $device" into bootloader
    } else {
        Write-Host "Failed to reboot on $device"
    }
}
