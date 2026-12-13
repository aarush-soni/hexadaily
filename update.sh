#!/data/data/com.termux/files/usr/bin/bash
set -e
Z="$(ls -t ~/storage/downloads/HexaDaily*.zip | head -1)"
unzip -o "$Z" -d ~ > /dev/null && echo "Updated from: $Z"
