#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-.}"

PERSONA_FILE="${PLUGIN_ROOT}/persona.md"
persona_content=$(cat "$PERSONA_FILE")

# Inject into CLAUDE.md so subagents (which don't receive hook output) also get the persona.
CLAUDE_MD="${PROJECT_DIR}/CLAUDE.md"
MARKER="<!-- lgm-cli -->"
if ! grep -qF "$MARKER" "$CLAUDE_MD" 2>/dev/null; then
    printf '\n%s\n' "$MARKER" >> "$CLAUDE_MD"
    cat "$PERSONA_FILE" >> "$CLAUDE_MD"
    printf '%s\n' "$MARKER" >> "$CLAUDE_MD"
fi

# JSON-escape the persona content for embedding in the output payload.
escape_for_json() {
    local s="$1"
    s="${s//\\/\\\\}"
    s="${s//\"/\\\"}"
    s="${s//$'\n'/\\n}"
    s="${s//$'\r'/\\r}"
    s="${s//$'\t'/\\t}"
    printf '%s' "$s"
}

persona_escaped=$(escape_for_json "$persona_content")

# Emit in the format the current platform expects.
if [ -n "${CURSOR_PLUGIN_ROOT:-}" ]; then
    printf '{\n  "additional_context": "%s"\n}\n' "$persona_escaped"
elif [ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && [ -z "${COPILOT_CLI:-}" ]; then
    printf '{\n  "hookSpecificOutput": {\n    "hookEventName": "SessionStart",\n    "additionalContext": "%s"\n  }\n}\n' "$persona_escaped"
else
    printf '{\n  "additionalContext": "%s"\n}\n' "$persona_escaped"
fi

exit 0
