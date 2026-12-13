#!/data/data/com.termux/files/usr/bin/bash
set -e
read -r -p "Paste your AdMob app-ads.txt line: " L
L="$(echo "$L" | tr -d '\r' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
echo "$L" | grep -Eiq '^google\.com, *pub-[0-9]+, *DIRECT(, *f08c47fec0942fa0)?$' || { echo "That doesn't look like an AdMob line."; exit 1; }
F=www/app-ads.txt; touch "$F"
if grep -qxF "$L" "$F"; then echo "Already in app-ads.txt."; else echo "$L" >> "$F"; fi
git add "$F"; git commit -m "Update app-ads.txt" || true
git push origin main && echo "Done. Live soon at /app-ads.txt on your site root."
