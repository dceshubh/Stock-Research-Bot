# 📊 Stock Research Bot

An autonomous daily stock research report, delivered to your inbox every weekday morning — powered by Claude AI + Brevo.

Claude searches the web, picks **10 stocks to buy and 10 to sell** (large-cap + small/mid-cap, all with specific catalysts), renders a dark-themed HTML report, and sends it as a scheduled Brevo email campaign — fully unattended.

---

## How it works

```
6:00 AM PT (weekdays)
      │
      ▼
GitHub Actions triggers Claude CLI
      │
      ├─ Step 1 ── Get today's date + compute SCHEDULED_AT (UTC+4min)
      │
      ├─ Step 2 ── 5 web searches: S&P premarket, macro outlook,
      │            Fed/CPI/jobs, earnings calendar, geopolitical risks
      │
      ├─ Step 3 ── Per-stock research for all candidates
      │            (2 searches/stock × 20+ candidates)
      │            Diversification enforced across 10 sector categories
      │
      ├─ Step 4 ── Render dark-themed HTML report:
      │            Market Pulse · 20 stock cards · 5 Key Risks
      │
      └─ Step 5 ── POST to Brevo /v3/emailCampaigns → scheduled send
```

---

## Report structure

Each daily email contains:

| Section | Content |
|---|---|
| **Market Pulse** | Dow / S&P 500 / Nasdaq levels + Fed rate, 3–4 sentence macro summary, theme chips |
| **10 Stocks to BUY** | 5 large/mega-cap + 5 small/mid-cap — entry range, target, stop-loss, catalyst, rationale |
| **10 Stocks to SELL** | 5 large/mega-cap + 5 small/mid-cap — exit price, fair value, catalyst, counter-thesis |
| **Key Risks** | 5 specific risks with dates/tickers from today's research |

Stock picks must span **≥ 4 of 10 sector categories** (mega-cap tech, semis, AI software, cybersecurity, healthcare, industrials, fintech, recent IPOs, small/mid-cap growth, news-driven names).

---

## Setup

### Prerequisites

- [Claude Code CLI](https://claude.ai/code) installed and logged in
- Brevo account with sender ID `1` and recipient list ID `3` configured
- `ANTHROPIC_API_KEY` and `BREVO_API_KEY`

### Run manually

```bash
export BREVO_API_KEY=your-key
./run.sh
```

### Schedule via cron (Mac)

```bash
bash setup-cron.sh    # adds crontab entry at 6 AM PDT weekdays
crontab -e            # replace YOUR_BREVO_API_KEY_HERE with real key
```

> **Winter note:** The cron uses `0 13 * * 1-5` (13:00 UTC = 6 AM PDT). In PST (winter) that's 5 AM — change to `0 14` for 6 AM PST.

### Schedule via GitHub Actions (recommended)

1. Fork / push this repo to GitHub
2. Add two repository secrets:
   - `ANTHROPIC_API_KEY`
   - `BREVO_API_KEY`
3. The workflow in `.github/workflows/` fires automatically on the cron schedule and supports manual trigger via **Actions → Run workflow**

---

## Project structure

```
stock-research/
├── tasks/
│   └── daily-stock-research.md   # Full Claude prompt — research logic + HTML template + Brevo send
├── run.sh                        # Local runner (manual / cron)
├── setup-cron.sh                 # One-time Mac cron installer
├── .github/
│   └── workflows/
│       └── daily-stock-research.yml
├── CLAUDE.md                     # Guidance for Claude Code
└── README.md
```

All research logic, the HTML template, sector rules, and the Brevo API call live in `tasks/daily-stock-research.md`. That's the only file you need to edit to change what the report looks like or which sectors it covers.

---

## Customization

| What to change | Where |
|---|---|
| Report HTML design | `tasks/daily-stock-research.md` — Step 4 template |
| Sector categories / stock universe | Step 3 in the same file |
| Number of stocks | Step 3 and the quality checklist at the bottom |
| Email subject / sender / list | Step 5 curl command |
| Schedule | `.github/workflows/daily-stock-research.yml` cron line |

---

## Tech

- **Claude claude-sonnet-4-6** via Claude Code CLI (`--print`, `--max-turns 50`)
- **WebSearch** tool for real-time market data (no paid data feed needed)
- **Brevo** transactional/campaign API for email delivery
- **GitHub Actions** for scheduling and secrets management

---

*AI-generated research for informational purposes only. Not financial advice.*
