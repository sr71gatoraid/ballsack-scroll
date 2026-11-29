#!/usr/bin/env bash
set -euo pipefail
kwriteconfig6 --file kwinrc --group Plugins --key ballsackscrollEnabled false

# The Qt 6 qdbus binary is named differently across distributions.
qdbus=
for candidate in qdbus6 qdbus-qt6 /usr/lib/qt6/bin/qdbus /usr/lib64/qt6/bin/qdbus; do
  if command -v "$candidate" >/dev/null 2>&1; then
    qdbus=$candidate
    break
  fi
done
if [[ -n $qdbus ]]; then
  "$qdbus" org.kde.KWin /Effects org.kde.kwin.Effects.unloadEffect ballsackscroll >/dev/null
elif command -v gdbus >/dev/null 2>&1; then
  gdbus call --session --dest org.kde.KWin --object-path /Effects \
    --method org.kde.kwin.Effects.unloadEffect ballsackscroll >/dev/null
else
  printf '%s\n' 'Could not find qdbus or gdbus; log out and back in to unload the effect.' >&2
fi
printf '%s\n' 'Ballsack Scroll disabled.'
