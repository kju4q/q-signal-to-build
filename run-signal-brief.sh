#!/bin/bash
# run-signal-brief.sh
# Fetches bookmarks FIRST (agent can't skip them), then runs the brief
# and delivers to Telegram. Fully automated.

export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"

SKILL_DIR="$HOME/.hermes/skills/signal-to-build-brief"
BOOKMARKS_FILE="$SKILL_DIR/bookmarks.json"

echo "[$(date)] fetching bookmarks..."
xurl bookmarks -n 25 > "$BOOKMARKS_FILE" 2>"$SKILL_DIR/bookmarks.err"

if [ -s "$BOOKMARKS_FILE" ]; then
  echo "[$(date)] bookmarks saved to $BOOKMARKS_FILE"
else
  echo "[$(date)] WARNING: bookmarks fetch returned nothing. Check xurl auth. Continuing with x_search only."
fi

echo "[$(date)] running brief..."
hermes -z "run my signal brief and send the final brief to telegram chat 837983151"
