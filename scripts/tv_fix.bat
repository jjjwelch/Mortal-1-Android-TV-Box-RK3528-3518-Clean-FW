@echo off
cd /d C:\platform-tools
adb.exe connect 192.168.0.59:2025
set A=adb.exe -s 192.168.0.59:2025
echo === DISABLING === > tv_fix_log.txt
%A% shell am force-stop com.andoridxh.store >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.andoridxh.store >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.liajt.appstore >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.liajt.appstore >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.liajt.otaapk >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.liajt.otaapk >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.android.chensen.fota >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.android.chensen.fota >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.android.nfx >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.android.nfx >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.example.urlindexshop >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.example.urlindexshop >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.swe.myapplication >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.swe.myapplication >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.ftest >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.ftest >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.cghs.stresstest >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.cghs.stresstest >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.xhsx.agingcheckservice >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.xhsx.agingcheckservice >> tv_fix_log.txt 2>&1
%A% shell am force-stop com.charon.rocketfly >> tv_fix_log.txt 2>&1
%A% shell pm disable-user --user 0 com.charon.rocketfly >> tv_fix_log.txt 2>&1
echo === UNKNOWN SOURCES OFF, VERIFIER ON === >> tv_fix_log.txt
%A% shell settings put secure install_non_market_apps 0 >> tv_fix_log.txt 2>&1
%A% shell settings put global package_verifier_enable 1 >> tv_fix_log.txt 2>&1
%A% shell settings put global verifier_verify_adb_installs 1 >> tv_fix_log.txt 2>&1
echo === CHECK === >> tv_fix_log.txt
%A% shell pm list packages -d >> tv_fix_log.txt 2>&1
%A% shell pm list packages | findstr /i "mgstv aptoide" >> tv_fix_log.txt 2>&1
echo Done. Log: C:\platform-tools\tv_fix_log.txt
pause
