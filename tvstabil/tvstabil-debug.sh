#!/bin/sh
# Debug TV Stabil via broadcast CONFIG (fitur CLI bawaan aplikasi)
# Pakai:  sh tvstabil-debug.sh [ping|status|errors|playlist|reload|next|prev|help]
#         sh tvstabil-debug.sh "play Metro"
#         sh tvstabil-debug.sh "play 18"
#         sh tvstabil-debug.sh "quality sedang"
# Override device: SERIAL=192.168.1.28:5555 sh tvstabil-debug.sh status
# (app harus sedang terbuka di foreground)

SERIAL="${SERIAL:-192.168.1.28:5555}"
CMD="${1:-ping}"

adb -s "$SERIAL" logcat -c >/dev/null 2>&1
adb -s "$SERIAL" shell "am broadcast -a id.tvstabil.player.CONFIG --es cmd \"$CMD\"" >/dev/null
sleep 2
adb -s "$SERIAL" logcat -d -s TVStabilCLI TVStabilUpdater TVProxy | sed 's/^.*I TVStabilCLI: //; s/^.*W TVStabilCLI: //; s/^.*E TVStabilUpdater: //'
