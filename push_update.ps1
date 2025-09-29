''' Program to push newest SW update file on all Android devices '''

# Get the newest .zip file from folder "UPDATE"
$latestZip = Get-ChildItem -Path ".\UPDATE" -Filter "*.zip" | Sort-Object LastWriteTime -Descending | Select-Object -First 1

# Filter lines that end with "device" and extract the device ID
$devices = adb devices | Select-String "device$" | ForEach-Object { ($_ -split "`t")[0] }

# Loop through each device
foreach ($device in $devices) {
    Write-Host "Pushing .zip file on $device..."

    # Push .zip file on the current device
    adb -s $device push $latestZip.FullName /sdcard/

    # Check if the push succeeded
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully pushed .zip file on $device"
    } else {
        Write-Host "Failed to pushed .zip file on $device"
    }
}
