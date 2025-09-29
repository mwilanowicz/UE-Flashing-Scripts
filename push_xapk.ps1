''' Program to push newest XAPK files on all Android devices '''

# Get the newest .xapk file from folder "XAPK"
$latestXAPK = Get-ChildItem -Path ".\XAPK" -Filter "*.xapk" | Sort-Object LastWriteTime -Descending | Select-Object -First 1

# Filter lines that end with "device" and extract the device ID
$devices = adb devices | Select-String "device$" | ForEach-Object { ($_ -split "`t")[0] }

# Loop through each device
foreach ($device in $devices) {
    Write-Host "Pushing .xapk file on $device..."

    # Push .xapk file on the current device
    adb -s $device push $latestXAPK.FullName /sdcard/

    # Check if the push succeeded
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully pushed .xapk file on $device"
    } else {
        Write-Host "Failed to pushed .xapk file on $device"
    }
}
