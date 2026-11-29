@echo off
cd /d C:\platform-tools
adb.exe connect 192.168.0.59:2025
set A=adb.exe -s 192.168.0.59:2025
set R=tv_daemon_check.txt
echo === RUNNING BEFORE === > %R%
%A% shell "su 0 ps -A | grep -iE 'daemon12138|qemu|chrome|ztd|zto|runsh|prebuilt'" >> %R% 2>&1
echo === STOPPING daemon12138 (until next reboot) === >> %R%
%A% shell "su 0 setprop ctl.stop daemon12138" >> %R% 2>&1
%A% shell "su 0 pkill -f daemon12138" >> %R% 2>&1
echo === RUNNING AFTER === >> %R%
%A% shell "su 0 ps -A | grep -iE 'daemon12138|qemu|ztd|zto|runsh|prebuilt'" >> %R% 2>&1
echo === /data/adb/prebuilt === >> %R%
%A% shell "su 0 ls -laR /data/adb/prebuilt" >> %R% 2>&1
echo === /data/local/tmp === >> %R%
%A% shell "su 0 ls -la /data/local/tmp" >> %R% 2>&1
echo === /data/log.log tail === >> %R%
%A% shell "su 0 tail -n 80 /data/log.log" >> %R% 2>&1
echo === NETWORK (all, with owners) === >> %R%
%A% shell "su 0 netstat -tunap" >> %R% 2>&1
echo Done. Results in C:\platform-tools\%R%
pause
