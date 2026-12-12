#!/usr/bin/env sh
# Render the showcase in every theme to examples/out/ using the dev fonts.
# Download Inter + JetBrains Mono into fonts-dev/ first (see README).
set -e
cd "$(dirname "$0")/.."
mkdir -p examples/out
for theme in zinc stone midnight paper ink; do
  typst compile --root . --font-path fonts-dev --ignore-system-fonts \
    --input theme="$theme" examples/showcase.typ "examples/out/showcase-$theme-{p}.png" --ppi 110
  typst compile --root . --font-path fonts-dev --ignore-system-fonts \
    --input theme="$theme" examples/showcase.typ "examples/out/showcase-$theme.pdf"
done
echo "rendered to examples/out/"
