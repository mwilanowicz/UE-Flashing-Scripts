''' Program to install .apk files on all Android devices '''

# Get all connected devices
$devices = adb devices | Select-String "device$" | ForEach-Object { ($_ -split "`t")[0] }

# Get all .apk files from the "APK" folder (relative to the script location)
$apkFolder = Join-Path -Path $PSScriptRoot -ChildPath "APK"
$apkFiles = Get-ChildItem -Path $apkFolder -Filter *.apk

# Loop through each device
foreach ($device in $devices) {
    Write-Host "Installing APKs on $device..."

    foreach ($apk in $apkFiles) {
        Write-Host "Installing $($apk.Name)..."
        adb -s $device install -r $apk.FullName

        if ($LASTEXITCODE -eq 0) {
            Write-Host "Successfully installed $($apk.Name) on $device"
        } else {
            Write-Host "Failed to install $($apk.Name) on $device"
        }
    }
}
