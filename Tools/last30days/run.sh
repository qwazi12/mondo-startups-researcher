#!/usr/bin/env bash
# Runs the last30days engine for this project.
# - Uses a private yt-dlp in Tools/last30days/.venv (the shared one is left alone because live Scrapper uses it).
# - Never reads browser cookies.
# - Saves briefs to Research/last30days (gitignored: they quote third-party posts).
# Usage: Tools/last30days/run.sh "<topic>" [engine flags...] [--plan - <<'PLAN_EOF' ... PLAN_EOF]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
VENV="$ROOT/Tools/last30days/.venv"
ENGINE="$ROOT/.claude/skills/last30days/scripts/last30days.py"
[ -x "$VENV/bin/python" ] || { echo "Missing $VENV. Run Tools/last30days/install.sh first." >&2; exit 1; }
[ -f "$ENGINE" ] || { echo "Missing $ENGINE. Run Tools/last30days/install.sh first." >&2; exit 1; }
mkdir -p "$ROOT/Research/last30days"
export PATH="$VENV/bin:$PATH"
# The skill forces yt-dlp's "android" YouTube client by default; YouTube refuses it as of 2026-12-14. Empty = yt-dlp default.
export LAST30DAYS_YT_PLAYER_CLIENT="${LAST30DAYS_YT_PLAYER_CLIENT-}"
exec "$VENV/bin/python" -I "$ENGINE" "$@" --no-browser-cookies --save-dir="$ROOT/Research/last30days"
