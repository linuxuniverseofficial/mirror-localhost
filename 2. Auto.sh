#!/bin/bash

MIRROR_PATH="/srv/mirror/debs"

mkdir -p "$MIRROR_PATH"
cd "$MIRROR_PATH"

echo "[+] Levantando lista de pacotes instalados..."
dpkg --get-selections | grep -v deinstall | awk '{print $1}' | \
xargs apt-cache depends --recurse --no-recommends --no-suggests \
  --no-conflicts --no-breaks --no-replaces --no-enhances | \
grep "^\w" | sort -u | \
xargs apt-get download 2>/dev/null

echo "[+] Gerando índice do repositório..."
dpkg-scanpackages . | gzip -9c > Packages.gz

echo "[+] Concluído em $MIRROR_PATH"
