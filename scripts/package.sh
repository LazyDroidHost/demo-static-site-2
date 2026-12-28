#!/usr/bin/env bash
# Packs site/ into release/site.zip, with the version filled in.
# Usage: scripts/package.sh <version>
set -euo pipefail
version="${1:?usage: scripts/package.sh <version>}"
[[ "$version" =~ ^[A-Za-z0-9._-]+$ ]] || { echo "error: strange version: $version" >&2; exit 1; }
cd "$(dirname "$0")/.."
rm -rf build release
mkdir release
cp -R site build
find build -type f \( -name '*.html' -o -name '*.json' \) -exec perl -pi -e "s/\@VERSION\@/$version/g" {} +
(cd build && zip -q -X -r ../release/site.zip . -x '.DS_Store' '*/.DS_Store')
rm -r build
(cd release && { command -v sha256sum >/dev/null && sha256sum site.zip || shasum -a 256 site.zip; } > SHA256SUMS.txt)
