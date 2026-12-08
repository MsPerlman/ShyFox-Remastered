#!/usr/bin/env sh
# ShyFox Remastered installer for Linux and macOS
# copies the theme into your firefox profile so you do not have to dig through hidden folders
#
# usage from the repository folder
#   sh install.sh
#   sh install.sh --accent red
#   sh install.sh --profile /path/to/profile
#   sh install.sh --no-user-js

set -e

src=$(cd "$(dirname "$0")" && pwd)
profile=""
accent=""
userjs=1

while [ $# -gt 0 ]; do
  case "$1" in
    --profile) profile="$2"; shift 2 ;;
    --accent) accent="$2"; shift 2 ;;
    --no-user-js) userjs=0; shift ;;
    *) echo "Unknown option: $1"; exit 1 ;;
  esac
done

# same colors as the extension presets or internal pages and toolbars start arguing
case "$accent" in
  "") color="" ;;
  blue) color="#3584E4" ;;
  red) color="#FA1E4E" ;;
  purple) color="#9141AC" ;;
  green) color="#2EC27E" ;;
  orange) color="#FF7800" ;;
  pink) color="#E66197" ;;
  *) echo "Accent must be blue, red, purple, green, orange or pink."; exit 1 ;;
esac

if [ ! -f "$src/chrome/userChrome.css" ]; then
  echo "Run this script from the ShyFox Remastered folder (the one that contains the chrome folder)."
  exit 1
fi

# firefox hides its profiles in a different place on every packaging format someone invented
if [ -z "$profile" ]; then
  for root in \
    "$HOME/Library/Application Support/Firefox" \
    "$HOME/.mozilla/firefox" \
    "$HOME/.config/mozilla/firefox" \
    "$HOME/snap/firefox/common/.mozilla/firefox" \
    "$HOME/.var/app/org.mozilla.firefox/.mozilla/firefox"; do
    [ -f "$root/profiles.ini" ] || continue
    # the install section wins because the profile marked default is often some leftover nobody uses
    rel=$(awk -F= '{sub(/\r$/, "")} /^\[Install/ {s=1; next} /^\[/ {s=0} s && $1=="Default" {print $2; exit}' "$root/profiles.ini")
    if [ -z "$rel" ]; then
      rel=$(awk -F= '{sub(/\r$/, "")} /^\[Profile/ {p=""; d=0} $1=="Path" {p=$2} $1=="Default" && $2=="1" {d=1} d && p {print p; exit}' "$root/profiles.ini")
    fi
    [ -n "$rel" ] || continue
    case "$rel" in
      /*) profile="$rel" ;;
      *) profile="$root/$rel" ;;
    esac
    break
  done
fi

if [ -z "$profile" ] || [ ! -d "$profile" ]; then
  echo "No Firefox profile found. Start Firefox once, close it, or pass --profile (see about:support, Profile Folder)."
  exit 1
fi

echo "Profile: $profile"

# firefox rewrites prefs on exit and would happily undo half of this
if pgrep -x firefox >/dev/null 2>&1 || pgrep -x firefox-bin >/dev/null 2>&1 || pgrep -f "Firefox.app/Contents/MacOS/firefox" >/dev/null 2>&1; then
  echo "Firefox is running. Close it and run this again."
  exit 1
fi

stamp=$(date +%Y%m%d-%H%M%S)

# old chrome folder goes into a backup because someone always had a userChrome they loved
if [ -e "$profile/chrome" ]; then
  mv "$profile/chrome" "$profile/chrome-backup-$stamp"
  echo "Backed up the old chrome folder to $profile/chrome-backup-$stamp"
fi
cp -R "$src/chrome" "$profile/chrome"
echo "Copied the theme."

if [ "$userjs" = 1 ]; then
  if [ -f "$profile/user.js" ]; then
    cp "$profile/user.js" "$profile/user.js.backup-$stamp"
    echo "Backed up the old user.js to user.js.backup-$stamp"
  fi
  cp "$src/user.js" "$profile/user.js"
  echo "Copied user.js."
fi

# internal pages cannot read what the extension picks so the accent gets written straight into the file
if [ -n "$color" ]; then
  vars="$profile/chrome/ShyFox/shy-variables.css"
  awk -v c="$color" '!done && /--shy-accent-color: #[0-9A-Fa-f]+;/ {sub(/#[0-9A-Fa-f]+;/, c ";"); done=1} {print}' "$vars" > "$vars.tmp"
  mv "$vars.tmp" "$vars"
  echo "Accent set to $accent for the toolbars and internal pages."
fi

echo ""
echo "Done. Start Firefox."
echo "If the tabs show as a slim strip of icons, click the sidebar button at the top left."
echo "For the settings button, install the ShyFox Settings extension (see README)."
