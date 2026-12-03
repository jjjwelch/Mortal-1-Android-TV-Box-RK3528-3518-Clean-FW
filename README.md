# Mortal T1 Android TV Box (RK3528 / "RK3518") – Clean Firmware

A free "Google_TV" box (Mortal T1-type, Rockchip RK3528 sold as RK3518, AIC8800 Wi-Fi, 8 GB eMMC) came with malware built into its firmware. This repo holds the audit, the tools and the build script that produce a cleaned stock Android image.

> **Want the finished version?** This repo is the first clean-up. Two companion projects build on it:
> - **[Mortal-1 Custom Firmware](https://github.com/jjjwelch/Mortal-1-Android-TV-Box-RK3528-3518-Custom-FW)**: this clean image, tuned (honest RAM, faster memory and graphics), with a custom boot screen and a themed, see-through Settings. Ready-to-build kit with step-by-step flashing instructions.
> - **[Mortal-1 Custom TV Launcher](https://github.com/jjjwelch/Mortal-1-Custom-TV-Launcher)**: the sci-fi solar-system home screen built into the custom firmware. It also installs on its own on Android 9 or newer.

**Not included:** firmware images, because of their size and because they're vendor binaries. Keep your own `stock_backup/` safe somewhere else.

## Device fingerprint
- SoC: `rockchip,rk3528a`; DT model: `Rockchip RK3518 EVB1 DDR4 V10 Board`
- Build: fake `google/Google_TV` "Android 16". The real build is SDK 34 (Android 14), userdebug with release-keys.
- Bootloader unlocked, `verifiedbootstate=orange`, vbmeta flags = 2 (verification disabled), SELinux permissive
- `/system/xbin/su` is setuid and limited to the shell group, so root is available over ADB
- Wi-Fi/BT: AIC8800 (SDIO `c8a1`)
- Network ADB on TCP port 2025

## Malware found in the stock image
| Item | Location | What it does |
|---|---|---|
| `daemon12138` | `/system/bin`, started by `/system/etc/init/vendor.daemon12138.rc` as root (`u:r:su:s0`) after boot | 10 MB Go binary. Proxyware (`blnc.traffmonetizer.com`), "cloudPhone" docker/qemu VMs, headless Chrome automation, ZeroTier, MQTT, `cp.ketts.online`, `ipfly` API, remote `installApk`/`uninstallApk`/`runsh`. A BadBox-style residential-proxy/botnet agent. |
| `preinstall.sh` | `/system/bin`, started by vendor `/etc/init/init.box.rc` | Turns off package verification, disables the Google TV launcher, starts the vendor OTA service, and installs everything in `/system/preinstall` on first boot and after every factory reset. |
| `/system/preinstall/*.apk` | system | Xuper, Kora (pirate IPTV), Aptoide TV, plus Netflix, Prime, YouTube, Chrome, AirScreen. Magis TV (`com.android.mgstv`) was also found installed on the box. |
| `AppStore` (`com.andoridxh.store`), `AppStor-LG` (`com.liajt.appstore`) | `/system/app` | Hidden app stores that run with system UID |
| `ota` (`com.liajt.otaapk`), `ChihiUpdate` (`com.android.chensen.fota`), `RKUpdateService` | system | Vendor OTA updaters, which can push new firmware or apps |
| `NFXAccessibility` (`com.android.nfx`), `Netflix_shortcut` (`com.example.urlindexshop`, priv-app, uid 1000), `bt` (`com.swe.myapplication`, uid 1000) | system | Apps disguised as system components |

Checked and found clean: `framework.jar`, `services.jar` (contains only vendor references to `com.liajt.setkey`/`otaapk`), `libandroid_runtime.so`. `Tubesky` is the Play Store (Phonesky). `CleanUp` is a harmless vendor helper.

## Tools
- `tools/lp_extract.py`: a minimal reader for `super.img` (LP metadata). It lists and extracts the logical partitions.
- `tools/clean_build.py`: builds `super_clean.img`. It extracts `system` and `vendor`, removes the items above with `debugfs -w`, checks each with `e2fsck -fn`, and writes the partitions back over the same extents. Partition sizes and LP metadata stay unchanged. Edit the `REMOVE` list to change what gets removed.
- `scripts/*.bat`: the Windows ADB scripts used for scanning, backup and hardware info.

## Partition layout (GPT, 512-byte sectors)
`super` starts at LBA `0x001FD000`, size 2400 MiB. `userdata` starts at `0x006AD000`. The full table is in `docs/partitions.txt`.

## Flashing (RKDevTool, loader mode)
1. Connect the box's OTG USB port to the PC with a USB-A to USB-A cable. Enter loader mode with `adb reboot loader`, or hold the reset/AV button while powering on.
2. In RKDevTool, write `super_clean.img` at address `0x001FD000`. Write that one item only.
3. Reboot, then factory reset from Settings so `/data` starts clean.

To restore the original, write `stock_backup/super.img` at the same address.

## Verified after flashing (2026-11-29)
The box was flashed with `super_clean.img` and factory reset, then checked with `scripts/tv_verify_clean.bat` (it got a new IP, 192.168.0.61):
- All 13 removed paths are gone from the running system, including `daemon12138`, `preinstall.sh`, `/system/preinstall`, `init.box.rc`, the app stores, the updaters and the disguised apps.
- None of the flagged processes are running, and none of the flagged packages (Magis, Aptoide, Xuper, Kora, vendor stores/OTA) are installed.
- `/data/adb` and `/data/local/tmp` are empty apart from the WebView flags file.
- Package verification settings are back to Android defaults (no longer forced off).
- The only outside network connections go to Google (Play services, Play Store, Assistant). Port 8872 on localhost is Bluetooth's standard btsnoop debug socket.

Still present by design: setuid `su` (shell group only), userdebug build, and network ADB on port 2025. Turn off network debugging when you aren't using it.
