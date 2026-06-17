#!/bin/bash
# Daily Stock Research — manual run script
# Usage: ./run.sh
# Requires: claude CLI installed + `claude login` done + BREVO_API_KEY set

set -e

# ── Set your Brevo API key here (or export it in your shell profile) ──
# export BREVO_API_KEY="your-brevo-api-key-here"

if [ -z "$BREVO_API_KEY" ]; then
  echo "❌ BREVO_API_KEY is not set."
  echo "   Either export it in this script or run: export BREVO_API_KEY=your-key"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TASK_FILE="$SCRIPT_DIR/tasks/daily-stock-research.md"

echo "🚀 Starting daily stock research at $(date)"
echo "📄 Task file: $TASK_FILE"
echo ""

claude \
  --print \
  --max-turns 50 \
  --allowedTools "WebSearch,Bash" \
  "$(cat "$TASK_FILE")"

echo ""
echo "✅ Done at $(date)"
