#!/data/data/com.termux/files/usr/bin/bash
su -c 'kill -CONT $(pidof thermald) 2>/dev/null; echo sprd-governor > /sys/class/devfreq/23100000.gpu/governor; for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo schedutil > "$c"; done; echo "[BENMASK] Normal Mode Restored!"'
