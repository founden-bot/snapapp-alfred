#!/bin/bash
# Annotate Clipboard Image: saves the copied image to a temporary PNG and opens it in SnapApp.
app=$(bash ./snapapp.sh) || { open "macappstore://apps.apple.com/app/id6817683799"; echo "SnapApp is not installed. It is free on the Mac App Store."; exit 0; }
file="${TMPDIR:-/tmp}/SnapApp Clipboard $(date +%Y-%m-%d\ at\ %H.%M.%S).png"
if ! osascript -e 'on run argv' -e 'set png to (the clipboard as «class PNGf»)' -e 'set f to open for access (POSIX file (item 1 of argv)) with write permission' -e 'set eof f to 0' -e 'write png to f' -e 'close access f' -e 'end run' "$file" >/dev/null 2>&1; then
  echo "The clipboard holds no image"; exit 0
fi
open -a "$app" "$file"
