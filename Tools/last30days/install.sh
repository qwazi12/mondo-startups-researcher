#!/usr/bin/env bash
# Reinstalls the last30days skill into this project at a pinned commit, without the plugin's Stop hook.
set -euo pipefail
REPO=https://github.com/mvanhorn/last30days-skill.git
PIN=930df75c30e135cb812d0284cbf1a33d536b7f07   # v4.10.0, 2026-12-14
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
git clone -q https://github.com/mvanhorn/last30days-skill.git "$TMP/repo"
git -C "$TMP/repo" checkout -q "$PIN"
mkdir -p "$ROOT/.claude/skills"
rsync -a --delete --exclude assets "$TMP/repo/skills/last30days/" "$ROOT/.claude/skills/last30days/"
uv venv -q --allow-existing --python python3.13 "$ROOT/Tools/last30days/.venv"
uv pip install -q --python "$ROOT/Tools/last30days/.venv/bin/python" "yt-dlp[default]"
echo "Installed last30days @ $PIN"
