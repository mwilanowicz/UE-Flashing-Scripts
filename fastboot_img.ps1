''' Program to boot disc images on all Android devices'''

# Download the newest .img file from folder "IMAGE"
$latestImg = Get-ChildItem -Path ".\IMAGE" -Filter "*.img" | Sort-Object LastWriteTime -Descending | Select-Object -First 1

# Filter lines that end with "fastboot" and extract the device ID
$devices = fastboot devices | Select-String "fastboot$" | ForEach-Object { ($_ -split "\s+")[0] }

# Time delay between each boot
$delaySeconds = 2

# Loop through each device
foreach ($device in $devices) {
    Write-Host "Booting patched disc image into $device..."

    # Boot patched disc image on the current device
    fastboot -s $device boot $latestImg.FullName

    # Check if the boot of a disk succeeded
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully booted $device" into bootloader
    } else {
        Write-Host "Failed to boot on $device"
    }

    # Wait a bit before moving to the next device
    Start-Sleep -Seconds $delaySeconds
}
