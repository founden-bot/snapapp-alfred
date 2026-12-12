#!/bin/bash
# Open in SnapApp (File Action): opens the selected images in SnapApp. Alfred passes them tab-separated.
app=$(bash ./snapapp.sh) || { open "macappstore://apps.apple.com/app/id6817683799"; echo "SnapApp is not installed. It is free on the Mac App Store."; exit 0; }
IFS=$'\t' read -r -a files <<< "$1"
[ "${#files[@]}" -gt 0 ] || exit 0
open -a "$app" "${files[@]}"
