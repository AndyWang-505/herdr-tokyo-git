#!/usr/bin/env bash
# Copies the tokyo-git mod from a working Herdr home into this repo. extras/review lives here.
set -euo pipefail
home=${HERDR_APP_HOME:-$HOME/.config/herdr-app}
repo=$(cd "$(dirname "$0")/.." && pwd)
rm -rf "$repo/mods/tokyo-git"
mkdir -p "$repo/mods/tokyo-git"
cp "$home/mods/tokyo-git/mod.json" "$home/mods/tokyo-git/main.js" "$home/mods/tokyo-git/tokyonight_moon.yml" "$repo/mods/tokyo-git/"
echo "synced from $home"
