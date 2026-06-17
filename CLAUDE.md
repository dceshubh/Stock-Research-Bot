# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A headless Claude automation that runs daily stock research and emails a formatted HTML report via Brevo. The entry point is `tasks/daily-stock-research.md` — a prompt file that instructs Claude to search the web, pick 20 stocks (10 buy / 10 sell, large + small/mid cap), render an HTML report, and send it as a Brevo scheduled email campaign.

## Running

```bash
export BREVO_API_KEY=your-key
./run.sh
```

`run.sh` invokes the Claude CLI in non-interactive mode:
```
claude --print --max-turns 50 --allowedTools "WebSearch,Bash" "$(cat tasks/daily-stock-research.md)"
```

## Cron setup (one-time)

```bash
bash setup-cron.sh   # adds a crontab entry, then edit it to fill in the real API key
crontab -e           # replace YOUR_BREVO_API_KEY_HERE
```

Schedule: `0 13 * * 1-5` = 6 AM PDT (13:00 UTC). In winter PST this fires at 5 AM — adjust to `0 14` if needed.

## Architecture

The entire workflow lives in `tasks/daily-stock-research.md` as a structured Claude prompt:

| Step | What happens |
|------|--------------|
| 1 | Get current UTC time; compute `SCHEDULED_AT` (+4 min) and `TODAY_DISPLAY` |
| 2 | 5 web searches for market pulse (S&P premarket, outlook, Fed/macro, earnings, geopolitics) |
| 3 | Per-stock web searches for all candidates; enforce diversification across 10 sector categories |
| 4 | Render a dark-themed HTML report with 20 stock cards (buy/sell), market pulse, and 5 key risks |
| 5 | POST to Brevo `/v3/emailCampaigns` with `scheduledAt`; sender ID 1, list ID 3 |

## Brevo integration

- Endpoint: `POST https://api.brevo.com/v3/emailCampaigns`
- Auth: `api-key: $BREVO_API_KEY` header
- Sender: `{"id": 1}`
- Recipient list: `{"listIds": [3]}`
- HTML is JSON-escaped via `python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))'`
- If Brevo returns `"scheduledAt in the past"`: re-run `date -u`, add 5 minutes, retry

## Modifying the task

The HTML template and all research logic are in `tasks/daily-stock-research.md`. The quality checklist at the bottom of that file defines the acceptance criteria Claude must meet before sending.
