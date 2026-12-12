#!/bin/bash
# Annotate Latest Screenshot: opens the newest screenshot from the macOS screenshot folder in SnapApp.
app=$(bash ./snapapp.sh) || { open "macappstore://apps.apple.com/app/id6817683799"; echo "SnapApp is not installed. It is free on the Mac App Store."; exit 0; }
dir=$(defaults read com.apple.screencapture location 2>/dev/null)
dir="${dir/#\~/$HOME}"
[ -d "$dir" ] || dir="$HOME/Desktop"
newest=""; newest_time=0
while IFS= read -r file; do
  [ "$(dirname "$file")" = "${dir%/}" ] || continue
  t=$(stat -f %m "$file" 2>/dev/null) || continue
  if [ "$t" -gt "$newest_time" ]; then newest_time=$t; newest=$file; fi
done < <(mdfind -onlyin "$dir" "kMDItemIsScreenCapture == 1" 2>/dev/null)
if [ -z "$newest" ]; then echo "No screenshot found in ${dir/#$HOME/~}"; exit 0; fi
open -a "$app" "$newest"
