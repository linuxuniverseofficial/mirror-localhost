#!/bin/bash

MIRROR_PATH="/home/ztge/deb"

mkdir -p "$MIRROR_PATH"
cd "$MIRROR_PATH"

echo "[+] Levantando lista de pacotes instalados..."
dpkg --get-selections | grep -v deinstall | awk '{print $1}' | \
xargs apt-cache depends --recurse --no-recommends --no-suggests \
  --no-conflicts --no-breaks --no-replaces --no-enhances | \
grep "^\w" | sort -u > /tmp/lista-pacotes.txt

echo "[+] Baixando pacotes..."
while read pkg; do
    apt-get download "$pkg" 2>/dev/null || echo "[!] Ignorado: $pkg"
done < /tmp/lista-pacotes.txt

echo "[+] Gerando índice do repositório..."
dpkg-scanpackages . | gzip -9c > Packages.gz

echo "[+] Concluído em $MIRROR_PATH"
