#!/data/data/com.termux/files/usr/bin/bash
set -e
N="${1:?Usage: bash store.sh <store-name>  (e.g. play, samsung, amazon)}"
ask(){ read -r -p "$1: " v; echo "$v"; }
P=$(ask "Package name (e.g. com.yourname.hexadaily)")
A=$(ask "AdMob App ID (has ~)")
B=$(ask "Banner unit ID (has /)")
I=$(ask "Interstitial unit ID")
R=$(ask "Rewarded unit ID")
T=$(ask "Test ads? 1=yes 0=no")
[[ "$P" =~ ^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$ ]] || { echo "Bad package name"; exit 1; }
[[ "$A" == *~* && "$B" == */* && "$I" == */* && "$R" == */* ]] || { echo "App ID needs ~, unit IDs need /"; exit 1; }
mkdir -p stores
printf 'PACKAGE=%s\nADMOB_APP_ID=%s\nBANNER=%s\nINTER=%s\nREWARD=%s\nTEST=%s\n' "$P" "$A" "$B" "$I" "$R" "$T" > "stores/$N.env"
git add -A; git commit -m "Store profile: $N" || true
git push origin main && echo "Saved stores/$N.env and pushed."
