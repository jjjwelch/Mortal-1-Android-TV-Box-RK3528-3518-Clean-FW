@echo off
cd /d C:\platform-tools
adb.exe connect 192.168.0.59:2025
set A=adb.exe -s 192.168.0.59:2025
set R=tv_hwinfo.txt
echo === ENABLE WIRELESS DEBUGGING TOGGLE === > %R%
%A% shell settings put global adb_wifi_enabled 1 >> %R% 2>&1
%A% shell settings get global adb_wifi_enabled >> %R% 2>&1
echo === ROOT CHECK === >> %R%
%A% shell "su 0 id" >> %R% 2>&1
echo === DT MODEL === >> %R%
%A% shell "cat /proc/device-tree/model; echo; cat /proc/device-tree/compatible | tr '\0' ' '" >> %R% 2>&1
echo. >> %R%
echo === CMDLINE === >> %R%
%A% shell "su 0 cat /proc/cmdline" >> %R% 2>&1
echo === PARTITIONS BY NAME === >> %R%
%A% shell "ls -l /dev/block/by-name/" >> %R% 2>&1
echo === PARTITION SIZES === >> %R%
%A% shell "cat /proc/partitions" >> %R% 2>&1
echo === STORAGE FREE === >> %R%
%A% shell "df -h /data /sdcard" >> %R% 2>&1
echo === MEMORY === >> %R%
%A% shell "grep MemTotal /proc/meminfo" >> %R% 2>&1
echo === WIFI / BT CHIP === >> %R%
%A% shell "lsmod" >> %R% 2>&1
%A% shell "for d in /sys/bus/sdio/devices/*; do echo $d; cat $d/vendor $d/device 2>/dev/null; done" >> %R% 2>&1
%A% shell "getprop | grep -iE 'wifi|wlan|bt\.|bluetooth' " >> %R% 2>&1
%A% shell "su 0 dmesg | grep -iE 'aic|wifi|wlan|rtl|bcm|ssv|sdio' | head -60" >> %R% 2>&1
echo === ETHERNET === >> %R%
%A% shell "ls /sys/class/net" >> %R% 2>&1
echo === KERNEL === >> %R%
%A% shell "uname -a" >> %R% 2>&1
echo === DONE === >> %R%
echo Done. Results in C:\platform-tools\%R%
pause
