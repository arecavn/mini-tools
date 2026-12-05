#!/bin/zsh
# fix-vietnamese-typing.sh (alias: fixkeyvi): fix Vietnamese typing (OpenKey, EVKey, GoTiengViet) on macOS
# Restarts the input app and, if Secure Input is on, names the app holding it and how to release it.
# Changes nothing else: no keystrokes sent, no permissions needed.

apps=(OpenKey EVKey GoTiengViet)
app=""
for a in $apps; do pgrep -xq "$a" && { app=$a; break; }; done
[ -z "$app" ] && app=${FIXKEYVI_APP:-OpenKey}

pid=$(ioreg -l -w 0 | grep -o '"kCGSSessionSecureInputPID"=[0-9]*' | grep -o '[0-9]*$' | sort -u | head -1)

pkill -x "$app"; sleep 2; open -a "$app" && echo "$app restarted"

if [ -z "$pid" ] || [ "$pid" = 0 ]; then echo "Secure Input: off - try typing now"; exit 0; fi
holder=$(ps -o comm= -p "$pid" 2>/dev/null); holder=${holder:-unknown}
echo "Secure Input: ON, held by $holder (pid $pid)"
case "$holder" in
  *Terminal*|*iTerm*|*Tabby*|*Warp*|*Alacritty*|*kitty*|*Ghostty*)
    echo "Fix: in that terminal's app menu, turn off \"Secure Keyboard Entry\"." ;;
  *loginwindow*)
    echo "Fix: lock the screen (Control+Command+Q) and unlock. Still stuck -> Apple menu > Log Out." ;;
  *)
    echo "Fix: close that app's password field or quit the app."
    echo "Still stuck -> lock the screen (Control+Command+Q) and unlock; last resort: Apple menu > Log Out." ;;
esac
