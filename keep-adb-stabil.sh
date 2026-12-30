#!/bin/sh
# Auto-reconnect ADB TV/device - jalankan:  sh keep-adb-stabil.sh
# Override IP/port:  IP=192.168.1.28 PORT=5555 sh keep-adb-stabil.sh
# Stop: Ctrl+C

IP="${IP:-192.168.1.28}"
PORT="${PORT:-5555}"
SERIAL="${IP}:${PORT}"
INTERVAL="${INTERVAL:-10}"

echo "[adb-stabil] target $SERIAL tiap ${INTERVAL}s (Ctrl+C untuk stop)"

cycle=0
while true; do
  cycle=$((cycle + 1))

  if ! adb -s "$SERIAL" get-state >/dev/null 2>&1; then
    echo "[$(date '+%H:%M:%S')] putus, reconnect ke $SERIAL ..."
    adb disconnect "$SERIAL" >/dev/null 2>&1
    adb connect "$SERIAL"
  fi

  if adb -s "$SERIAL" get-state >/dev/null 2>&1; then
    # Tiap ~60 detik: pastikan layar/WiFi tidak tidur
    if [ $((cycle % 6)) -eq 1 ]; then
      adb -s "$SERIAL" shell '
        svc power stayon true
        settings put global stay_on_while_plugged_in 15
        settings put system screen_off_timeout 2147483647
        settings put global wifi_sleep_policy 1
        input keyevent WAKEUP
      ' >/dev/null 2>&1
      echo "[$(date '+%H:%M:%S')] OK: $SERIAL terhubung, TV dijaga tetap bangun"
    fi
  else
    echo "[$(date '+%H:%M:%S')] belum terhubung (cek WiFi/IP/port TV)"
  fi

  sleep "$INTERVAL"
done
