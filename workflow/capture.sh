#!/bin/bash
# Capture Area: SnapApp freezes the screen, you drag over an area, and it opens in SnapApp's editor.
app=$(bash ./snapapp.sh) || { open "macappstore://apps.apple.com/app/id6817683799"; echo "SnapApp is not installed. It is free on the Mac App Store."; exit 0; }
sleep 0.2   # let Alfred's window close before the screen freezes
open -g -a "$app" "snapapp://capture"
