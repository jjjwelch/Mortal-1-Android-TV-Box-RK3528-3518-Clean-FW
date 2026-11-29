@echo off
cd /d C:\platform-tools
set A=adb.exe -s 192.168.0.59:2025
adb.exe connect 192.168.0.59:2025
set R=tv_report3.txt
echo === REMOVE FLAGGED APPS === > %R%
%A% uninstall com.android.mgstv >> %R% 2>&1
%A% shell pm uninstall --user 0 com.android.mgstv >> %R% 2>&1
%A% uninstall cm.aptoidetv.pt >> %R% 2>&1
%A% shell pm uninstall --user 0 cm.aptoidetv.pt >> %R% 2>&1
echo === PROPS === >> %R%
%A% shell getprop >> %R% 2>&1
echo === ACCESSIBILITY === >> %R%
%A% shell settings get secure enabled_accessibility_services >> %R% 2>&1
echo === PROXY === >> %R%
%A% shell settings get global http_proxy >> %R% 2>&1
%A% shell settings get global global_http_proxy_host >> %R% 2>&1
echo === UNKNOWN SOURCES / VERIFIER === >> %R%
%A% shell settings get secure install_non_market_apps >> %R% 2>&1
%A% shell settings get global package_verifier_enable >> %R% 2>&1
%A% shell settings get global verifier_verify_adb_installs >> %R% 2>&1
echo === DEVICE ADMIN === >> %R%
%A% shell dumpsys device_policy >> %R% 2>&1
echo === THIRD PARTY APPS === >> %R%
%A% shell pm list packages -3 -i -f >> %R% 2>&1
echo === ALL PACKAGES === >> %R%
%A% shell pm list packages -f -i -U >> %R% 2>&1
echo === DISABLED === >> %R%
%A% shell pm list packages -d >> %R% 2>&1
echo === PROCESSES === >> %R%
%A% shell ps -A -o USER,PID,PPID,NAME >> %R% 2>&1
echo === TMP === >> %R%
%A% shell ls -la /data/local/tmp >> %R% 2>&1
echo === SU === >> %R%
%A% shell "which su; ls -la /system/xbin /system/bin/su 2>&1" >> %R% 2>&1
echo === NET TCP === >> %R%
%A% shell cat /proc/net/tcp >> %R% 2>&1
%A% shell cat /proc/net/tcp6 >> %R% 2>&1
echo === DONE === >> %R%
echo.
echo Scan finished. Results saved to C:\platform-tools\%R%
pause
