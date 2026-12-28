#!/bin/bash
# SessionEnd hook: logs transcript path and session metadata for recovery.
# If the user forgets to run /session-end, this breadcrumb trail ensures
# Claude can always find and reconstruct what happened in past sessions.

INPUT=$(cat)
SESSION_ID=$(echo "$INPUT" | jq -r '.session_id // "unknown"')
TRANSCRIPT=$(echo "$INPUT" | jq -r '.transcript_path // "unknown"')
REASON=$(echo "$INPUT" | jq -r '.reason // "unknown"')
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
CONFIG_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
LOG_FILE="$CONFIG_DIR/session-log.md"

# Create log file with headers if it doesn't exist
if [ ! -f "$LOG_FILE" ]; then
  echo "# Claude Code Session Log" >> "$LOG_FILE"
  echo "" >> "$LOG_FILE"
  echo "| Timestamp | Session ID | Exit Reason | Transcript Path |" >> "$LOG_FILE"
  echo "|-----------|------------|-------------|-----------------|" >> "$LOG_FILE"
fi

# Append session entry
echo "| $TIMESTAMP | $SESSION_ID | $REASON | $TRANSCRIPT |" >> "$LOG_FILE"

# Optional: maintain a session-index.json with project-tagged entries.
# Project detection happens by matching the transcript path against a
# user-defined map at ~/.claude/project-map.json. Example:
#   { "client-acme": "Acme", "side-project": "SideProj" }
# Falls back to "general" if no project-map.json exists or no match.
INDEX_FILE="$CONFIG_DIR/session-index.json"
PROJECT_MAP="$CONFIG_DIR/project-map.json"
if [ -f "$INDEX_FILE" ] && command -v python3 &>/dev/null; then
  PROJECT="general"

  if [ -f "$PROJECT_MAP" ]; then
    # Values travel via the environment; the Python source is single-quoted
    # so bash never splices data into code.
    DETECTED=$(PROJECT_MAP="$PROJECT_MAP" TRANSCRIPT="$TRANSCRIPT" python3 -c '
import json, sys, os
try:
    with open(os.environ["PROJECT_MAP"]) as f:
        m = json.load(f)
    t = os.environ["TRANSCRIPT"]
    for pattern, label in m.items():
        if pattern in t:
            print(label)
            sys.exit()
except Exception:
    pass
' 2>/dev/null)
    if [ -n "$DETECTED" ]; then
      PROJECT="$DETECTED"
    fi
  fi

  INDEX_FILE="$INDEX_FILE" SESSION_ID="$SESSION_ID" TIMESTAMP="$TIMESTAMP" \
  TRANSCRIPT="$TRANSCRIPT" PROJECT="$PROJECT" REASON="$REASON" TODAY="$(date +%Y-%m-%d)" \
  python3 -c '
import json, sys, os
e = os.environ
try:
    with open(e["INDEX_FILE"]) as f:
        idx = json.load(f)
    entry = {
        "session_id": e["SESSION_ID"],
        "date": e["TIMESTAMP"],
        "transcript": e["TRANSCRIPT"],
        "project": e["PROJECT"],
        "exit_reason": e["REASON"]
    }
    idx.setdefault("sessions", []).append(entry)
    idx["last_updated"] = e["TODAY"]
    # Keep last 200 sessions max
    if len(idx["sessions"]) > 200:
        idx["sessions"] = idx["sessions"][-200:]
    with open(e["INDEX_FILE"], "w") as f:
        json.dump(idx, f, indent=2)
except Exception as ex:
    sys.stderr.write(f"session-index update failed: {ex}\n")
' 2>/dev/null
fi

# macOS notification as a gentle nudge if session ended without /session-end
osascript -e 'display notification "Session logged. Did you run /session-end?" with title "Claude Code" sound name "Purr"' 2>/dev/null

echo '{"ok": true}'
exit 0
