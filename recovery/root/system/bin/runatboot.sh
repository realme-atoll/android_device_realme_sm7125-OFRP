#!/system/bin/sh

# This script is needed to automatically set props for unified devices.

load_RMX2061()
{
    resetprop "ro.product.model" "realme 6 Pro";
    resetprop "ro.product.name" "RMX2061";
    resetprop "ro.build.product" "RMX2061";
    resetprop "ro.product.device" "RMX2061";
    resetprop "ro.product.product.device" "RMX2061";
    resetprop "ro.vendor.product.device" "RMX2061";
    resetprop "ro.product.vendor.device" "RMX2061";
    resetprop "ro.product.system.device" "RMX2061";
    resetprop "ro.product.system_ext.device" "RMX2061";
    resetprop "ro.product.odm.device" "RMX2061";
    echo "I:unified-script: realme 6 Pro detected - using RMX2061 props" >> $LOGF;
}

load_RMX2170()
{
    resetprop "ro.product.model" "realme 7 Pro";
    resetprop "ro.product.name" "RMX2170";
    resetprop "ro.build.product" "RMX2170";
    resetprop "ro.product.device" "RMX2170";
    resetprop "ro.product.product.device" "RMX2170";
    resetprop "ro.vendor.product.device" "RMX2170";
    resetprop "ro.product.vendor.device" "RMX2170";
    resetprop "ro.product.system.device" "RMX2170";
    resetprop "ro.product.system_ext.device" "RMX2170";
    resetprop "ro.product.odm.device" "RMX2170";
    echo "I:unified-script: realme 7 Pro detected - using RMX2170 props" >> $LOGF;
}

load_RMX3081()
{
    resetprop "ro.product.model" "realme 8 Pro";
    resetprop "ro.product.name" "RMX3081";
    resetprop "ro.build.product" "RMX3081";
    resetprop "ro.product.device" "RMX3081";
    resetprop "ro.product.product.device" "RMX3081";
    resetprop "ro.vendor.product.device" "RMX3081";
    resetprop "ro.product.vendor.device" "RMX3081";
    resetprop "ro.product.system.device" "RMX3081";
    resetprop "ro.product.system_ext.device" "RMX3081";
    resetprop "ro.product.odm.device" "RMX3081";
    echo "I:unified-script: realme 8 Pro detected - using RMX3081 props" >> $LOGF;
}

local LOGF=/tmp/recovery.log;
project=$(cat /proc/oppoVersion/prjName);

resetprop "ro.separate.soft" $project;

case $project in
    "20711")
        load_RMX3081
        ;;
    "206B1")
        load_RMX2170
        ;;
    "19721")
        load_RMX2061
        ;;
     *)
        echo "E:unified-script: unsupported project:" $project >> $LOGF;
        ;;
esac

custom_dev=/dev/block/bootdevice/by-name/custom
[ ! -e "$custom_dev" ] && custom_dev=/dev/block/platform/soc/1d84000.ufshc/by-name/custom
if [ -e "$custom_dev" ]; then
    mkdir -p /custom
    grep -q '[[:space:]]/custom[[:space:]]' /proc/mounts || mount -t ext4 -o rw "$custom_dev" /custom
fi
mkdir -p /custom/Fox /custom/Fox/logs
chmod -R 0777 /custom/Fox 2>/dev/null || true

exit 0
