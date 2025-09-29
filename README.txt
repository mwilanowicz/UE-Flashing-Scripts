----------------------------------------------------------------------------------------------------------------------
HOW TO:

To run powershell script in cmd run:

powershell.exe .\script.ps1

*Change "script" with proper filename

- From APK folder all .apk files will be installed on every UE connected
- From UPDATE folder the latest (modified) .zip file will get pushed on every UE connected
- From IMAGE folder the latest (modified) .img file will get pushed/booted (depending on script) on every UE connected

PUT NECCESSARY .ZIP AND .IMG FILES FOR UE MODELS ACCORDINGLY

!!!WHEN USING FASTBOOT SCRIPTS BE CAREFUL WITH CONNECTION OF UE'S AND .IMG FILES USED (IMPROPER .IMG FILE OR INTERRUPTED CONNECTION MAY BRICK THE UE'S)!!!

----------------------------------------------------------------------------------------------------------------------
ABOUT:

1. To streamline the entire procedure, I wrote PowerShell scripts that allow performing the necessary steps on multiple Android devices simultaneously (sequentially).

2. Make sure that all UE's are plugged into USB-hub (which is connected to your PC). Each UE must have your PC autorized as trusted.

3. The scripts:

- bootloader: Program to reboot all devices into bootloader mode
    (Bootloader is a special startup mode that allows installing the OS, unlocking the device, or accessing advanced service functions.)
	Here needed to be able to use fastboot scrips

- install_apk: Program to install .apk files
    (.apk is an Android app installation package used for manual app installation outside Google Play.)

- push_img: Program to push the newest boot.img file
    (boot.img contains the system startup image responsible for launching Android OS.)

- push_update: Program to push the newest software update file
    (Software update files contain new versions of the OS)

- push_xapk: Program to push the newest XAPK files
    (XAPK is an extended Android app package format that includes both .apk and additional data like OBB files.)

- fastboot_unlock: Program to unlock the bootloader
   (Unlocking the bootloader allows installing custom software and modifying the system.)

- fastboot_img: Program to boot disc images on all devices
    (Disc image is a file containing a full copy of an OS or app, used for installation or testing.)
