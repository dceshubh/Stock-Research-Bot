#!/bin/bash
# Sets up a Mac cron job to run daily stock research at 6 AM PT on weekdays.
# Run this once: bash setup-cron.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RUN_SCRIPT="$SCRIPT_DIR/run.sh"
LOG_FILE="$SCRIPT_DIR/run.log"

# 6 AM PT = 13:00 UTC (PDT summer) / 14:00 UTC (PST winter)
# Using 13:00 UTC so it fires at 6 AM during summer (PDT). In winter it'll be 5 AM — adjust if needed.
CRON_LINE="0 13 * * 1-5 BREVO_API_KEY=YOUR_BREVO_API_KEY_HERE $RUN_SCRIPT >> $LOG_FILE 2>&1"

echo "📋 Adding cron job..."
echo ""
echo "Cron line to be added:"
echo "$CRON_LINE"
echo ""

# Add to crontab (preserving existing entries)
(crontab -l 2>/dev/null; echo "$CRON_LINE") | crontab -

echo "✅ Cron job added. Verify with: crontab -l"
echo ""
echo "⚠️  IMPORTANT: Replace YOUR_BREVO_API_KEY_HERE in the cron line with your actual key."
echo "   Edit with: crontab -e"
