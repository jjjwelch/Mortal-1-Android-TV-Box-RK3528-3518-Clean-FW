@echo off
cd /d C:\platform-tools
adb.exe connect 192.168.0.59:2025
set A=adb.exe -s 192.168.0.59:2025
if not exist stock_backup mkdir stock_backup
echo Backing up stock firmware. super is about 2.4 GB and takes the longest.
%A% shell "ls -l /dev/block/by-name/; cat /proc/partitions" > stock_backup\partition_layout.txt 2>&1
%A% exec-out "su 0 dd if=/dev/block/mmcblk0 bs=512 count=34 2>/dev/null" > stock_backup\gpt_primary.img
%A% exec-out "su 0 dd if=/dev/block/mmcblk0 bs=512 count=16384 2>/dev/null" > stock_backup\first_8MB_loader.img
echo === DEVICE SHA256 === > stock_backup\sha256_device.txt
echo Reading security...
%A% exec-out "su 0 dd if=/dev/block/by-name/security bs=4194304 2>/dev/null" > stock_backup\security.img
%A% shell "su 0 sha256sum /dev/block/by-name/security" >> stock_backup\sha256_device.txt 2>&1
echo Reading uboot...
%A% exec-out "su 0 dd if=/dev/block/by-name/uboot bs=4194304 2>/dev/null" > stock_backup\uboot.img
%A% shell "su 0 sha256sum /dev/block/by-name/uboot" >> stock_backup\sha256_device.txt 2>&1
echo Reading trust...
%A% exec-out "su 0 dd if=/dev/block/by-name/trust bs=4194304 2>/dev/null" > stock_backup\trust.img
%A% shell "su 0 sha256sum /dev/block/by-name/trust" >> stock_backup\sha256_device.txt 2>&1
echo Reading misc...
%A% exec-out "su 0 dd if=/dev/block/by-name/misc bs=4194304 2>/dev/null" > stock_backup\misc.img
%A% shell "su 0 sha256sum /dev/block/by-name/misc" >> stock_backup\sha256_device.txt 2>&1
echo Reading dtbo...
%A% exec-out "su 0 dd if=/dev/block/by-name/dtbo bs=4194304 2>/dev/null" > stock_backup\dtbo.img
%A% shell "su 0 sha256sum /dev/block/by-name/dtbo" >> stock_backup\sha256_device.txt 2>&1
echo Reading vbmeta...
%A% exec-out "su 0 dd if=/dev/block/by-name/vbmeta bs=4194304 2>/dev/null" > stock_backup\vbmeta.img
%A% shell "su 0 sha256sum /dev/block/by-name/vbmeta" >> stock_backup\sha256_device.txt 2>&1
echo Reading boot...
%A% exec-out "su 0 dd if=/dev/block/by-name/boot bs=4194304 2>/dev/null" > stock_backup\boot.img
%A% shell "su 0 sha256sum /dev/block/by-name/boot" >> stock_backup\sha256_device.txt 2>&1
echo Reading recovery...
%A% exec-out "su 0 dd if=/dev/block/by-name/recovery bs=4194304 2>/dev/null" > stock_backup\recovery.img
%A% shell "su 0 sha256sum /dev/block/by-name/recovery" >> stock_backup\sha256_device.txt 2>&1
echo Reading backup...
%A% exec-out "su 0 dd if=/dev/block/by-name/backup bs=4194304 2>/dev/null" > stock_backup\backup.img
%A% shell "su 0 sha256sum /dev/block/by-name/backup" >> stock_backup\sha256_device.txt 2>&1
echo Reading metadata...
%A% exec-out "su 0 dd if=/dev/block/by-name/metadata bs=4194304 2>/dev/null" > stock_backup\metadata.img
%A% shell "su 0 sha256sum /dev/block/by-name/metadata" >> stock_backup\sha256_device.txt 2>&1
echo Reading baseparameter...
%A% exec-out "su 0 dd if=/dev/block/by-name/baseparameter bs=4194304 2>/dev/null" > stock_backup\baseparameter.img
%A% shell "su 0 sha256sum /dev/block/by-name/baseparameter" >> stock_backup\sha256_device.txt 2>&1
echo Reading super...
%A% exec-out "su 0 dd if=/dev/block/by-name/super bs=4194304 2>/dev/null" > stock_backup\super.img
%A% shell "su 0 sha256sum /dev/block/by-name/super" >> stock_backup\sha256_device.txt 2>&1
echo Reading mmcblk0boot0...
%A% exec-out "su 0 dd if=/dev/block/by-name/mmcblk0boot0 bs=4194304 2>/dev/null" > stock_backup\mmcblk0boot0.img
%A% shell "su 0 sha256sum /dev/block/by-name/mmcblk0boot0" >> stock_backup\sha256_device.txt 2>&1
echo Reading mmcblk0boot1...
%A% exec-out "su 0 dd if=/dev/block/by-name/mmcblk0boot1 bs=4194304 2>/dev/null" > stock_backup\mmcblk0boot1.img
%A% shell "su 0 sha256sum /dev/block/by-name/mmcblk0boot1" >> stock_backup\sha256_device.txt 2>&1
echo === PC SHA256 === > stock_backup\sha256_pc.txt
for %%f in (stock_backup\*.img) do certutil -hashfile "%%f" SHA256 >> stock_backup\sha256_pc.txt
echo.
echo Backup finished: C:\platform-tools\stock_backup
pause
