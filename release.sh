#!/data/data/com.termux/files/usr/bin/bash
set -e
V="${1:?Usage: bash release.sh v1.0.0 \"message\"}"
git add -A
git commit -m "${2:-Release $V}" || true
git push origin main
git tag "$V"
git push origin "$V"
echo "Pushed. APK builds on GitHub: Actions tab, then Releases."
