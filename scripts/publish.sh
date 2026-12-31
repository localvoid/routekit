#!/usr/bin/env bash

set -euo pipefail

CURRENT_VER=$(jq -r .version package.json)
PKG_NAME=$(jq -r .name package.json)
PUBLISHED_VER=$(npm --no-workspaces view "$PKG_NAME" version 2>/dev/null || echo "")

if [[ "$PUBLISHED_VER" == "$CURRENT_VER" ]]; then
  exit 0
fi

ARCHIVE="${PWD}/archive.tgz"

# Stage in a temp directory so AGENTS.consumer.md ships as the
# package-root AGENTS.md.
STAGING="$(mktemp -d)"
cp -r dist src "$STAGING/"
cp package.json README.md LICENSE-MIT LICENSE-APACHE "$STAGING/"
cp AGENTS.consumer.md "$STAGING/AGENTS.md"
mkdir -p "$STAGING/docs"
cp docs/best-practices.md "$STAGING/docs/"

(cd "$STAGING" && bun pm pack --filename "$ARCHIVE")
npm --no-workspaces publish "$ARCHIVE" --access public "$@"
rm -rf "$STAGING" "$ARCHIVE"
