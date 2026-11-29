@echo off
cd /d C:\platform-tools
adb.exe connect 192.168.0.59:2025
set A=adb.exe -s 192.168.0.59:2025
echo === RE-ENABLING === > tv_undo_log.txt
%A% shell pm enable com.andoridxh.store >> tv_undo_log.txt 2>&1
%A% shell pm enable com.liajt.appstore >> tv_undo_log.txt 2>&1
%A% shell pm enable com.liajt.otaapk >> tv_undo_log.txt 2>&1
%A% shell pm enable com.android.chensen.fota >> tv_undo_log.txt 2>&1
%A% shell pm enable com.android.nfx >> tv_undo_log.txt 2>&1
%A% shell pm enable com.example.urlindexshop >> tv_undo_log.txt 2>&1
%A% shell pm enable com.swe.myapplication >> tv_undo_log.txt 2>&1
%A% shell pm enable com.ftest >> tv_undo_log.txt 2>&1
%A% shell pm enable com.cghs.stresstest >> tv_undo_log.txt 2>&1
%A% shell pm enable com.xhsx.agingcheckservice >> tv_undo_log.txt 2>&1
%A% shell pm enable com.charon.rocketfly >> tv_undo_log.txt 2>&1
echo Done.
pause
