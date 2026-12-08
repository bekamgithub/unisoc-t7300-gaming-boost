# itel S26 Ultra / Unisoc T7300 Gaming Performance Scripts

> [!WARNING]
> **Thermal & Battery Safety Warning**
> - **Use at your own risk:** `pubg.sh` pauses Unisoc's userspace thermal daemon (`thermald`) and locks CPU and GPU clocks (`23100000.gpu`) to maximum `performance` mode, which increases power draw and heat output.
> - **Monitor temperatures:** While kernel-level emergency cutoffs remain active, prolonged gaming without `thermald` can cause high skin/battery temperatures and accelerated battery wear. Never play while charging, and avoid letting battery temperatures exceed **44°C–45°C**.
> - **Restore normal mode afterward:** Always run `normal.sh` (or reboot) after finishing your gaming session so `thermald` resumes and clocks return to daily battery-saving governors (`sprd-governor` / `schedutil`).


Lightweight root shell scripts for sustained gaming performance (PUBG Mobile, etc.) on the **itel S26 Ultra** (Unisoc T7300 / Mali-G57 MP2, Android 15).

## Scripts

- **`pubg.sh`**: Pauses Unisoc's userspace thermal daemon (`thermald`) via `SIGSTOP` and locks `23100000.gpu` and all CPU cores to the `performance` governor to prevent aggressive early frame-rate throttling.
- **`normal.sh`**: Resumes `thermald` (`SIGCONT`) and restores the GPU (`sprd-governor`) and CPU (`schedutil`) governors back to stock daily battery settings.

## Requirements

- Rooted device (Magisk)
- [Termux](https://f-droid.org) & [Termux:Widget](https://f-droid.org) (F-Droid builds) for 1-tap home screen shortcuts

## Setup (1-Tap Home Screen Shortcuts)

1. Push both scripts to your device via ADB:
   ```bash
   adb push pubg.sh /data/local/tmp/pubg.sh
   adb push normal.sh /data/local/tmp/normal.sh
   ```
2. Open **Termux**, grant Superuser access, and copy them into `~/.shortcuts/`:
   ```bash
   mkdir -p ~/.shortcuts && su -c "cp /data/local/tmp/pubg.sh \(HOME/.shortcuts/PUBG_Boost && cp /data/local/tmp/normal.sh \)HOME/.shortcuts/Normal_Mode && chown -R (id -u):(id -g) \(HOME/.shortcuts && chmod 755\)HOME/.shortcuts/*"
   ```
3. Enable **Display over other apps** for Termux in Android Settings, then add **Termux:Widget** shortcuts (`PUBG_Boost` and `Normal_Mode`) to your home screen.

> **Note:** Monitor battery and device temperatures during long gaming sessions and tap `Normal_Mode` afterward so clocks and `thermald` return to normal.

## License
MIT
