#!/bin/zsh
# fix-vietnamese-typing.sh (alias: fixkeyvi): Vietnamese typing stopped working on a MacBook (macOS) (OpenKey, EVKey, GoTiengViet)
# -> restart the input app, show which app holds Secure Input, offer a screen lock to release it.

apps=(OpenKey EVKey GoTiengViet)
app=""
for a in $apps; do pgrep -xq "$a" && { app=$a; break; }; done
[ -z "$app" ] && app=${FIXKEYVI_APP:-OpenKey}

pid=$(ioreg -l -w 0 | grep -o '"kCGSSessionSecureInputPID"=[0-9]*' | grep -o '[0-9]*$' | sort -u | head -1)

pkill -x "$app"; sleep 2; open -a "$app" && echo "$app restarted"

if [ -z "$pid" ]; then echo "Secure Input: off - try typing now"; exit 0; fi
echo "Secure Input: STUCK, held by $(ps -o comm= -p $pid) (pid $pid)"
echo "Tip: close that app's password field, or quit the app."
read "ans?Lock screen to release it? [y/N] "
[[ "$ans" == [yY] ]] && osascript -e 'tell application "System Events" to keystroke "q" using {control down, command down}'
echo "Still stuck after unlock -> Apple menu > Log Out"
