#!/data/data/com.termux/files/usr/bin/bash
set -e
K=~/hexadaily-release.jks
R="$(git config --get remote.origin.url | sed 's#.*github.com/##;s#\.git$##')"
if [ ! -f "$K" ]; then
  read -r -s -p "Choose a key password (6+ chars, remember it): " P; echo
  keytool -genkeypair -keystore "$K" -storetype PKCS12 -storepass "$P" -alias hexadaily -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=HexaDaily"
else echo "Key exists, reusing $K"; fi
read -r -s -p "Key password (to store as GitHub secret): " P; echo
base64 -w0 "$K" | gh secret set KS_B64 -R "$R"
printf %s "$P" | gh secret set KS_PASS -R "$R"
cp "$K" ~/storage/downloads/ && echo "Secrets set. BACKUP COPIED to Downloads: keep it safe, you can never replace this key."
