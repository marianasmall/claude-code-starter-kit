#!/bin/bash
# Permission ding — PermissionRequest hook.
# Plays a distinct sound when Claude is waiting for permission approval.
# Uses "Submarine" (deeper tone than the "Glass" completion sound) so the
# user can distinguish "Claude finished" from "Claude is stuck waiting."
#
# Optional: also sends a Pushover notification naming the tool that's waiting
# (if Pushover is configured). Falls back silently to just the Mac sound if
# Pushover isn't set up.

PERM_MARKER="/tmp/claude-permission-notified"

INPUT=$(cat)

TOOL_NAME=$(echo "$INPUT" | python3 -c "import sys,json; print(json.load(sys.stdin).get('tool_name','unknown'))" 2>/dev/null || echo "unknown")

# Build a human-readable description of what's being asked
TOOL_DESC="$TOOL_NAME"
case "$TOOL_NAME" in
    Bash)
        CMD=$(echo "$INPUT" | python3 -c "import sys,json; c=json.load(sys.stdin).get('tool_input',{}).get('command',''); print(c[:80]+'...' if len(c)>80 else c)" 2>/dev/null)
        [ -n "$CMD" ] && TOOL_DESC="Bash: $CMD"
        ;;
    Edit|Write)
        FILE=$(echo "$INPUT" | python3 -c "import sys,json; print(json.load(sys.stdin).get('tool_input',{}).get('file_path','').split('/')[-1])" 2>/dev/null)
        [ -n "$FILE" ] && TOOL_DESC="$TOOL_NAME: $FILE"
        ;;
    mcp__*)
        TOOL_DESC=$(echo "$TOOL_NAME" | python3 -c "import sys; n=sys.stdin.read().strip(); parts=n.split('__'); print(' '.join(parts[-2:]) if len(parts)>=2 else n)" 2>/dev/null || echo "$TOOL_NAME")
        ;;
esac

# Log the permission request
LOG_FILE="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/permission-log.md"
echo "- $(date '+%Y-%m-%d %H:%M') | $TOOL_DESC" >> "$LOG_FILE"

# Mac notification with tool context.
# The description is passed as an ARGUMENT (item 1 of argv), never spliced into
# the AppleScript source. Splicing let a double quote inside a pending command
# close the string and run its own `do shell script` before approval (fixed 0.2.5).
osascript -e 'on run argv' \
    -e 'display notification (item 1 of argv) with title "Claude Code" subtitle "Waiting for approval" sound name "Submarine"' \
    -e 'end run' -- "$TOOL_DESC" 2>/dev/null

# Optional Pushover (silently no-ops if not configured)
if [ ! -f "$PERM_MARKER" ]; then
    touch "$PERM_MARKER"
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
    source "$SCRIPT_DIR/pushover.sh" 2>/dev/null
    PUSHOVER_DEBOUNCE=0 send_pushover \
        "Claude Code — Approval Needed" \
        "$TOOL_DESC" \
        1 \
        2>/dev/null
fi

echo '{"ok": true}'
exit 0
