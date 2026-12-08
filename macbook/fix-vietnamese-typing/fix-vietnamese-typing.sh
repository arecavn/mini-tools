#!/bin/zsh
# fix-vietnamese-typing.sh (alias: fixkeyvi): fix Vietnamese typing (OpenKey, EVKey, GoTiengViet) on macOS
# Restarts the input app and, if Secure Input is on, names the app holding it and how to release it.
# Asks before quitting the holder app or locking the screen (default No). No keystrokes sent, no permissions needed.

apps=(OpenKey EVKey GoTiengViet)
app=""
for a in $apps; do pgrep -xq "$a" && { app=$a; break; }; done
[ -z "$app" ] && app=${FIXKEYVI_APP:-OpenKey}

pid=$(ioreg -l -w 0 | grep -o '"kCGSSessionSecureInputPID"=[0-9]*' | grep -o '[0-9]*$' | sort -u | head -1)

pkill -x "$app"; sleep 2; open -a "$app" && echo "$app restarted"

if [ -z "$pid" ] || [ "$pid" = 0 ]; then echo "Secure Input: off - try typing now"; exit 0; fi
holder=$(ps -o comm= -p "$pid" 2>/dev/null); holder=${holder:-unknown}
echo "Secure Input: ON, held by $holder (pid $pid)"
lock_screen() {
  if sysadminctl -screenLock status 2>&1 | grep -q immediate; then
    read "ans?Lock the screen now to release it (unlock with your password after)? [y/N] "
    [[ "$ans" == [yY] ]] && pmset displaysleepnow
  else
    echo "Fix: lock the screen (Control+Command+Q) and unlock."
  fi
  echo "Still stuck after unlock -> Apple menu > Log Out."
}
case "$holder" in
  *Terminal*|*iTerm*|*Tabby*|*Warp*|*Alacritty*|*kitty*|*Ghostty*)
    echo "Fix: in that terminal's app menu, turn off \"Secure Keyboard Entry\"." ;;
  *loginwindow*)
    lock_screen ;;
  *)
    read "ans?Quit that app to release it (unsaved work in it is lost)? [y/N] "
    if [[ "$ans" == [yY] ]]; then
      kill "$pid" && sleep 2 && echo "Quit pid $pid - try typing now; run fixkeyvi again if still stuck"
    else
      echo "Fix: close that app's password field or quit the app."
      lock_screen
    fi ;;
esac
