#!/bin/sh
# Rebuilds energy-flow-card-plus.js: upstream sources at a pinned commit + patches/.
# Needs git, node >= 22.18 and corepack. To change the card, edit the sources in .build/, then:
#   git -C .build add -N packages && git -C .build diff --binary > patches/modern-design-and-batteries.patch
set -eu
COMMIT=96cc92157ea0e19800fa0b101ed3f6e0d824cc22
cd "$(dirname "$0")/.."
if [ ! -d .build ]; then
  git init -q .build
  git -C .build fetch -q --depth 1 https://github.com/flixlix/flixlix-cards "$COMMIT"
  git -C .build checkout -q FETCH_HEAD
  git -C .build apply ../patches/modern-design-and-batteries.patch
  (cd .build && corepack pnpm install --frozen-lockfile)
fi
(cd .build/packages/flixlix-cards/energy-flow-card-plus && corepack pnpm build)
cp .build/packages/flixlix-cards/energy-flow-card-plus/dist/energy-flow-card-plus.js .
