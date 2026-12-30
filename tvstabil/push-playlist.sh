#!/bin/sh
# Dorong file M3U ke TV Stabil di device lewat broadcast CONFIG playlist_b64.
# Pakai:  sh push-playlist.sh [file.m3u]
# Override device: SERIAL=192.168.1.28:5555 sh push-playlist.sh ...
# Catatan: perintah CLI lain yang mengandung spasi ("play RCTI") harus dikirim
# sebagai satu argumen shell utuh, contoh:
#   adb -s $SERIAL shell 'am broadcast -a id.tvstabil.player.CONFIG --es cmd "play 18"'

SERIAL="${SERIAL:-192.168.1.28:5555}"
FILE="${1:-/root/tv/tvstabil/nasional-v3.m3u}"

adb -s "$SERIAL" shell am start -n id.tvstabil.player/.MainActivity >/dev/null
sleep 4
B64=$(base64 "$FILE" | tr -d '\n')
adb -s "$SERIAL" shell am broadcast -a id.tvstabil.player.CONFIG --es playlist_b64 "$B64"
sleep 2
adb -s "$SERIAL" logcat -c >/dev/null 2>&1
adb -s "$SERIAL" shell am broadcast -a id.tvstabil.player.CONFIG --es cmd ping >/dev/null
sleep 2
adb -s "$SERIAL" logcat -d -s TVStabilCLI | grep PONG
