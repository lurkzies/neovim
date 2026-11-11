#!/usr/bin/env bash
# Usage: tests/run.sh tests/<file>.lua  — runs a headless assertion script against THIS repo's config.
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
xdg="$(mktemp -d)"; trap 'rm -rf "$xdg"' EXIT
ln -s "$repo" "$xdg/nvim"
XDG_CONFIG_HOME="$xdg" nvim --headless "+luafile $repo/$1" +qa!
