#!/usr/bin/env bash
# Daily database backup, kept for 14 days. Only deletes files named daily-*, and only after a good new backup.
set -euo pipefail
umask 077
cd "$(dirname "$(readlink -f "$0")")"
mkdir -p backup
out="backup/daily-$(date +%Y%m%d-%H%M%S).dump"
trap 'rm -f "$out.tmp"' EXIT
docker compose exec -T db pg_dump -U pixelskins -Fc pixelskins > "$out.tmp"
# Not grep -q: it stops reading at the first match, and docker then fails at random on the closed pipe.
docker compose exec -T db pg_restore -l < "$out.tmp" | grep 'TABLE DATA public UserInventoryItem ' > /dev/null
mv "$out.tmp" "$out"
find backup -maxdepth 1 -type f -name 'daily-*.dump' -mtime +13 -delete
echo "backup ok: $out ($(stat -c %s "$out") bytes)"
