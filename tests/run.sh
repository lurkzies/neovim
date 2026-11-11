#!/usr/bin/env bash
# Usage: tests/run.sh tests/<file>.lua
# Runs a headless assertion script against THIS repo's config, with an isolated
# XDG data/state/cache dir so the user's real ~/.local/share/nvim is never touched.
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
root="${NVIM_TEST_ROOT:-$HOME/.cache/nvim-config-tests}"
mkdir -p "$root/config" "$root/data" "$root/state" "$root/cache"
ln -sfn "$repo" "$root/config/nvim"
export XDG_CONFIG_HOME="$root/config" XDG_DATA_HOME="$root/data" XDG_STATE_HOME="$root/state" XDG_CACHE_HOME="$root/cache"
nvim --headless "+luafile $repo/$1" +qa!
