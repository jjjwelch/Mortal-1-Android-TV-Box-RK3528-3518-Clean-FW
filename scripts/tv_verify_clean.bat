@echo off
cd /d C:\platform-tools
set IP=192.168.0.61:2025
adb.exe connect %IP%
set A=adb.exe -s %IP%
set R=tv_verify_clean.txt
echo === FILES THAT SHOULD BE GONE === > %R%
%A% shell "for f in /system/bin/daemon12138 /system/etc/init/vendor.daemon12138.rc /system/bin/preinstall.sh /system/preinstall /vendor/etc/init/init.box.rc /system/app/AppStore /system/app/AppStor-LG /system/app/ota /system/priv-app/ChihiUpdate /system/app/RKUpdateService /system/app/NFXAccessibility /system/priv-app/Netflix_shortcut /system/app/bt; do if [ -e $f ]; then echo STILL_PRESENT $f; else echo gone $f; fi; done" >> %R% 2>&1
echo === PROCESSES === >> %R%
%A% shell "su 0 ps -A | grep -iE 'daemon12138|qemu|ztd|zto|runsh|liajt|andoridxh|chensen|nfx|urlindex|swe\.my|rockchip.update'" >> %R% 2>&1
echo (blank above = nothing suspicious running) >> %R%
echo === PACKAGES THAT SHOULD BE GONE === >> %R%
%A% shell "pm list packages | grep -iE 'mgstv|aptoide|andoridxh|liajt.appstore|liajt.otaapk|chensen|com.android.nfx|urlindexshop|swe.myapplication|xuper|kora|rockchip.update'" >> %R% 2>&1
echo (blank above = all gone) >> %R%
echo === THIRD PARTY APPS === >> %R%
%A% shell "pm list packages -3 -i" >> %R% 2>&1
echo === VERIFIER / UNKNOWN SOURCES === >> %R%
%A% shell "settings get global package_verifier_enable; settings get global verifier_verify_adb_installs; settings get secure install_non_market_apps" >> %R% 2>&1
echo === /data/adb and /data/local/tmp === >> %R%
%A% shell "su 0 ls -la /data/adb /data/local/tmp" >> %R% 2>&1
echo === NETWORK === >> %R%
%A% shell "su 0 netstat -tunap" >> %R% 2>&1
echo === BUILD === >> %R%
%A% shell "getprop ro.build.fingerprint; uptime" >> %R% 2>&1
echo Done. Results in C:\platform-tools\%R%
pause
