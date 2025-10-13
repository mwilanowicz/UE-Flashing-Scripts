# Android Multi-Device PowerShell Automation

This repository contains a collection of **PowerShell scripts** designed to automate operations on multiple Android devices simultaneously.  
The scripts simplify repetitive tasks such as software installation, system updates, and bootloader management.

---

## HOW TO

### Running a PowerShell Script

To execute any script from the command prompt:

```bash
powershell.exe .\script.ps1
```

Replace `script` with the correct filename.

---

### Folder Structure and Behavior

- From the **APK** folder, all `.apk` files will be installed on every connected device.  
- From the **UPDATE** folder, the latest (most recently modified) `.zip` file will be pushed to all connected devices.  
- From the **IMAGE** folder, the latest (most recently modified) `.img` file will be pushed or booted (depending on the script) on all connected devices.

Ensure that the required `.zip` and `.img` files are provided for each device model accordingly.

---

### Important Warning

When using **fastboot** scripts, be extremely careful with both:
- The connection stability of connected devices.  
- The `.img` files being used.

Using an incorrect image or interrupting the process may permanently **brick** the devices.

---

## ABOUT

1. These PowerShell scripts automate sequential operations across multiple Android devices connected to a single PC.  
   The goal is to streamline the process of flashing, updating, and managing test devices in parallel.

2. Before running the scripts:
   - Connect all devices via a **USB hub** to your PC.  
   - Ensure that each device has your PC **authorized as a trusted ADB host**.

---

## AVAILABLE SCRIPTS

### bootloader.ps1
Reboots all connected devices into **bootloader mode**.  
Used as a prerequisite for fastboot operations.  
*(Bootloader mode allows OS installation, unlocking, and other service functions.)*

### install_apk.ps1
Installs all `.apk` files located in the **APK** folder.  
`.apk` files are standard Android app installation packages used for manual deployment.

### push_img.ps1
Pushes the most recently modified `boot.img` file to connected devices.  
`boot.img` contains the system startup image responsible for launching the Android OS.

### push_update.ps1
Pushes the latest software update `.zip` file to all devices.  
Update packages typically include new firmware or OS versions.

### push_xapk.ps1
Pushes the most recent `.xapk` file.  
An `.xapk` includes both the application (`.apk`) and its required assets (such as OBB files).

### fastboot_unlock.ps1
Unlocks the bootloader on all connected devices.  
Bootloader unlocking allows installing custom firmware and modifying system partitions.

### fastboot_img.ps1
Boots or flashes the latest `.img` file on all connected devices.  
An image file represents a complete OS or system component used for flashing or testing.

---

## Notes

- These scripts were created for controlled testing environments where multiple Android devices (UEs) must be managed at once.  
- Ensure proper file placement, stable USB connections, and compatible firmware versions before executing any fastboot-related operations.
