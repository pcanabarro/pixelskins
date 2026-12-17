#!/usr/bin/env bash
# Builds the plugin and packs it as dist/PixelSkins-<version>.zip, laid out to extract into game/csgo.
# Uses the .NET 10 SDK, or Docker when it is not installed.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
rm -rf bin/publish dist
if command -v dotnet >/dev/null; then
  dotnet publish -c Release -o bin/publish
else
  docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -e DOTNET_NOLOGO=1 -v "$PWD:/src" -w /src \
    mcr.microsoft.com/dotnet/sdk:10.0 dotnet publish -c Release -o bin/publish
fi
version="$(tr -d '[:space:]' < bin/publish/VERSION)"
css=dist/root/addons/counterstrikesharp
mkdir -p "$css/plugins/PixelSkins" "$css/gamedata" dist/root/cfg
cp -r bin/publish/. "$css/plugins/PixelSkins/"
rm -f "$css/plugins/PixelSkins/PixelSkins.pdb"
cp gamedata/inventory-simulator.json "$css/gamedata/"
cp -r cfg/PixelSkins dist/root/cfg/
(cd dist/root && zip -qr "../PixelSkins-$version.zip" .)
rm -rf dist/root
echo "dist/PixelSkins-$version.zip"
