#!/bin/bash
# Finds the installed SnapApp (Mac App Store, direct download or Setapp edition) and prints its path,
# preferring a copy in /Applications over any other copy Spotlight knows about.
query="kMDItemCFBundleIdentifier == 'im.snapapp.mac' || kMDItemCFBundleIdentifier == 'co.founden.nativesnippingtool' || kMDItemCFBundleIdentifier == 'im.snapapp.mac-setapp'"
path=$(mdfind "$query" 2>/dev/null | grep -E '\.app$' | awk '{ print (index($0, "/Applications/") == 1 ? 0 : 1) "\t" $0 }' | sort | cut -f2- | head -1)
[ -n "$path" ] || exit 1
printf '%s\n' "$path"
