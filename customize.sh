#!/system/bin/sh

DUMP_DIR="/sdcard/Scylla_Dump"

ui_print "- Starting Scylla dump by genksome"

mkdir -p "$DUMP_DIR"
if [ $? -eq 0 ]; then
    ui_print "- Target created: $DUMP_DIR"
else
    ui_print "! Failed to create target directory"
    abort "! Installation aborted"
fi

ui_print "- Dumping system libraries..."
for lib in libc.so libc++.so libm.so libdl.so liblog.so linker64; do
    if [ -f "/system/lib64/$lib" ]; then
        cp "/system/lib64/$lib" "$DUMP_DIR/" 2>/dev/null
    fi
done
for lib in libc.so libc++.so libm.so libdl.so liblog.so linker; do
    if [ -f "/system/lib/$lib" ]; then
        cp "/system/lib/$lib" "$DUMP_DIR/" 2>/dev/null
    fi
done
ui_print "- Libraries dumped."

ui_print "- Dumping key system APKs..."
if [ -f "/system/framework/framework-res.apk" ]; then
    cp "/system/framework/framework-res.apk" "$DUMP_DIR/"
    ui_print "- Copied: framework-res.apk"
fi

find /system/priv-app -maxdepth 2 -name "*.apk" | while read apk; do
    cp "$apk" "$DUMP_DIR/" 2>/dev/null
done
ui_print "- Priv-app APKs copied."

find /vendor/app -maxdepth 2 -name "*.apk" | while read apk; do
    cp "$apk" "$DUMP_DIR/" 2>/dev/null
done
ui_print "- Vendor APKs copied."

TOTAL_COUNT=$(ls -1 "$DUMP_DIR"/*.so "$DUMP_DIR"/*.apk 2>/dev/null | wc -l)
ui_print "- Dump complete. Total files: $TOTAL_COUNT"

ui_print "- Do you want to perform a soft restart now?"
ui_print "- Press VOL+ to restart, or wait 10 seconds to skip..."

START_TIME=$(date +%s)
TIMEOUT=10
KEY_PRESSED=0

while true; do
    NOW=$(date +%s)
    ELAPSED=$((NOW - START_TIME))
    REMAINING=$((TIMEOUT - ELAPSED))
    
    if [ $REMAINING -le 0 ]; then
        break
    fi

    KEY=$(timeout 1 getevent -lc 1 2>/dev/null | grep -oE 'KEY_VOLUMEUP' | head -1)
    if [ "$KEY" = "KEY_VOLUMEUP" ]; then
        KEY_PRESSED=1
        break
    fi
done

if [ $KEY_PRESSED -eq 1 ]; then
    ui_print "- VOL+ pressed. Restarting zygote..."
    setprop ctl.restart zygote
else
    ui_print "- Skipped."
fi
