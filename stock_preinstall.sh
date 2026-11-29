#!/system/bin/sh
FLAG_FILE="/data/local/tmp/preinstalled"
TMP_APK_FILE="/data/local/tmp/preinstall.apk"
setprop persist.led.switch 1
find /data/app -name "vmdl*.tmp" -exec rm -rf {} \;
pm grant com.google.android.tv.remote.service android.permission.BLUETOOTH_CONNECT

settings put global verifier_verify_adb_installs 0
settings put global package_verifier_enable 0

sleep 2
am startservice com.liajt.otaapk/.OtaService
#echo 1 > /sys/class/fd65x/playing 
PKGS=/system/preinstall/
MARK=/data/local/tmp/symbol_thirdpart_apks_installed
FLAG=/data/local/tmp/apks_installed_tcnt
TCNT=`find $PKGS -name "*.apk"| xargs ls  -lR|grep "^-"|wc -l`
echo "#########################################################"
echo $TCNT
echo "#########################################################"
sleep 1
settings put global package_verifier_user_consent -1

if [ ! -e $MARK ]; then
echo "booting the first time, so pre-install some APKs."
settings put global hdmi_control_enabled 0 
settings put global package_verifier_enable 0
settings put global package_verifier_include_adb 0
settings put global verifier_verify_adb_installs 0
settings put global package_verifier_app_auto_update 0
su
pm disable com.google.android.tvlauncher
#/system/bin/xapk_installer.sh
busybox find $PKGS -name "*\.apk" -exec sh /system/bin/pm install  {} \;
sync
sleep 1
# NO NEED to delete these APKs since we keep a mark under data partition.
# And the mark will be wiped out after doing factory reset, so you can install
# these APKs again if files are still there.
# busybox rm -rf $PKGS

touch $MARK
echo $TCNT >> $FLAG
echo "OK, installation complete."
fi;

#am startservice com.abc.ninja/.GuardService
if [ -e $FLAG ]; then

	TCNT_O=`cat $FLAG`

	if [ $TCNT_O -ne $TCNT  ] ; then


	echo "booting the second time, so pre-install some APKs."
	#/system/bin/xapk_installer.sh
	busybox find $PKGS -name "*\.apk" -exec sh /system/bin/pm install  {} \;
	echo "##########################OK, installation complete.#############################"
	fi;
fi;