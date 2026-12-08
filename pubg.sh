#!/data/data/com.termux/files/usr/bin/bash
su -c 'kill -STOP $(pidof thermald) 2>/dev/null; echo performance > /sys/class/devfreq/23100000.gpu/governor; for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance > "$c"; done; echo "[BENMASK] PUBG Boost Active!"'
