''' Program to push newest boot.img file on all Android devices '''

# Download the newest .zip file from folder "UPDATE"
$latestImg = Get-ChildItem -Path ".\IMAGE" -Filter "*.img" | Sort-Object LastWriteTime -Descending | Select-Object -First 1

# Filter lines that end with "device" and extract the device ID
$devices = adb devices | Select-String "device$" | ForEach-Object { ($_ -split "`t")[0] }

# Loop through each device
foreach ($device in $devices) {
    Write-Host "Pushing .img file on $device..."

    # Push .zip file on the current device
    adb -s $device push $latestImg.FullName /sdcard/

    # Check if the push succeeded
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully pushed .img file on $device"
    } else {
        Write-Host "Failed to pushed .img file on $device"
    }
}
