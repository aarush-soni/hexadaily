#!/data/data/com.termux/files/usr/bin/bash
# Writes app-ads.txt into your developer-website repo (the site root AdMob checks).
set -e
D="${SITE:-$HOME/pebbletapgames.github.io}"
[ -d "$D/.git" ] || git clone https://github.com/pebbletapgames/pebbletapgames.github.io "$D"
cd "$D"; F=app-ads.txt
[ "$1" = "replace" ] && printf '# app-ads.txt\n' > "$F"
read -r -p "Paste your AdMob app-ads.txt line: " L
L="$(echo "$L" | tr -d '\r' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
echo "$L" | grep -Eiq '^google\.com, *pub-[0-9]+, *DIRECT(, *f08c47fec0942fa0)?$' || { echo "That doesn't look like an AdMob line."; exit 1; }
touch "$F"
grep -qxF "$L" "$F" && echo "Already in app-ads.txt." || echo "$L" >> "$F"
git add "$F"; git commit -m "Update app-ads.txt" || true
git push origin main && echo "Done: https://pebbletapgames.github.io/app-ads.txt"
