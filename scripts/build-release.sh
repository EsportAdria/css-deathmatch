#!/usr/bin/env bash
# Builds the release zip a CS:S server installs from the panel: the upstream
# release with the plugins changed here and our settings file.
# Usage: scripts/build-release.sh <sourcemod dir> <upstream release tar.gz> <version> <output dir>
# <sourcemod dir> is addons/sourcemod of a SourceMod 1.12 package.
set -euo pipefail
sm=$(realpath "$1") upstream=$(realpath "$2") version=$3; mkdir -p "$4"; out=$(realpath "$4")
root=$(realpath "$(dirname "$0")/..")
echo "ef73d95c2174510495352471e440d9647a4a9ceadbef6549962436b621482f28  $upstream" | sha256sum -c --quiet
stage=$(mktemp -d); trap 'rm -rf "$stage"' EXIT
tar xzf "$upstream" -C "$stage"
base=$stage/addons/sourcemod
# CS:S servers are 32-bit, and CS:GO has its own deathmatch plugin.
rm -rf "$base/extensions/x64" "$base"/extensions/cssdm.ext.2.csgo.so "$stage/cfg/cssdm/spawns/csgo" "$stage/cfg/cssdm/cssdm.equip.txt"
cd "$root/scripting"
# Every plugin source changed here has to be in this list.
for plugin in dm_basics dm_equipment; do
  [ -f "$base/plugins/cssdm/$plugin.smx" ]
  "$sm/scripting/spcomp64" "$plugin.sp" -i include -i "$sm/scripting/include" -o "$base/plugins/cssdm/$plugin.smx"
  find "$base/scripting" -name "$plugin.sp" -exec cp "$plugin.sp" {} \;
done
mkdir -p "$base/configs/cssdm"
cp "$root/configs/cssdm/cssdm.equip.txt" "$base/configs/cssdm/"
find "$stage" -exec touch -d "@$(git -C "$root" log -1 --format=%ct)" {} +
zip=$out/css-deathmatch-$version.zip; rm -f "$zip"
cd "$stage" && find addons cfg -type f | LC_ALL=C sort | zip -q -X "$zip" -@
sha256sum "$zip"; stat -c %s "$zip"
