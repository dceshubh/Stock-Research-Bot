# Daily Stock Research Task

You are a financial research analyst. Produce a daily stock research report and send it via Brevo email.

---

## STEP 1 — Get current UTC time

Run this bash command:
```bash
date -u +"%Y-%m-%dT%H:%M:%SZ"
```
Add exactly 4 minutes to the result. Store as SCHEDULED_AT (e.g. if output is `2026-06-17T06:00:00Z`, use `2026-06-17T06:04:00Z`). You will use this in Step 5.

Also run:
```bash
date "+%A, %B %-d, %Y"
```
Store as TODAY_DISPLAY (e.g. "Tuesday, June 17, 2026").

---

## STEP 2 — Market research (run ALL searches before picking any stocks)

Run these web searches:
1. `S&P 500 premarket {today's date}`
2. `stock market outlook {today's date}`
3. `Fed rate CPI jobs report this week {current month year}`
4. `earnings reports this week {current month year} notable`
5. `geopolitical market risk {today's date}`

Note the key index levels (Dow, S&P 500, Nasdaq) and Fed rate from results.

---

## STEP 3 — Stock research

You must produce:
- **10 STOCKS TO BUY**: 5 Large/Mega-Cap + 5 Small/Mid-Cap & Under-the-Radar
- **10 STOCKS TO SELL**: 5 Large/Mega-Cap + 5 Small/Mid-Cap

**For each candidate stock, run these searches:**
- `{TICKER} stock analysis {today's date}`
- `{TICKER} price target analyst {current year}`

**Only include a stock if you found a specific, recent catalyst from today's research.**

**Diversification rule — picks must span at least 4 of these categories:**
- Mega-cap tech (AAPL, MSFT, GOOGL, AMZN, META, NVDA)
- Semiconductors (AMD, AVGO, QCOM, MU, CRWV, SMCI)
- AI software & observability (PLTR, SNOW, DDOG, CRM, NOW, MDB)
- Cybersecurity (CRWD, PANW, FTNT, ZS, S)
- Healthcare / biotech (LLY, MRK, MRNA, ISRG, NVO, RXRX)
- Industrials & infrastructure (GRC, GEV, CAT, PWR, CARR, ETN)
- Fintech & ad-tech (MGNI, AFRM, SQ, SOFI, TTD, HOOD)
- Recent IPOs & spinoffs (search `best performing recent IPO {current month year}`)
- Small/mid-cap growth (sub-$10B market cap names with real momentum today)
- Any name dominating financial news today with a clear, specific catalyst

**For sell candidates:** search Morningstar overvaluation, GF Value, technical breakdown signals, insider selling, dilutive equity offerings.

---

## STEP 4 — Write the HTML report

Replace every [PLACEHOLDER] with real researched data. Do not leave any placeholder unfilled.

```html
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
  * { margin: 0; padding: 0; box-sizing: border-box; }
  body { background: #0b0b16; color: #cccce0; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif; font-size: 15px; line-height: 1.6; padding: 20px; }
  .container { max-width: 800px; margin: 0 auto; }
  .header { text-align: center; padding: 40px 20px 30px; border-bottom: 1px solid #1e1e30; margin-bottom: 30px; }
  .header h1 { font-size: 28px; font-weight: 700; color: #e8e8ff; margin-bottom: 8px; }
  .header .meta { color: #6b7280; font-size: 13px; margin-bottom: 18px; }
  .badge-row { display: flex; gap: 10px; justify-content: center; flex-wrap: wrap; }
  .badge { padding: 5px 14px; border-radius: 20px; font-size: 12px; font-weight: 600; letter-spacing: 0.5px; }
  .badge-buy { background: rgba(74,222,128,0.15); color: #4ade80; border: 1px solid rgba(74,222,128,0.3); }
  .badge-sell { background: rgba(248,113,113,0.15); color: #f87171; border: 1px solid rgba(248,113,113,0.3); }
  .badge-cap { background: rgba(96,165,250,0.15); color: #60a5fa; border: 1px solid rgba(96,165,250,0.3); }
  .pulse-card { background: linear-gradient(135deg, #0e1830, #080e1e); border: 1px solid #1a2e50; border-radius: 12px; padding: 24px; margin-bottom: 30px; }
  .pulse-card h2 { font-size: 16px; color: #60a5fa; margin-bottom: 16px; text-transform: uppercase; letter-spacing: 1px; }
  .index-pills { display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 16px; }
  .index-pill { background: #0d1a2e; border: 1px solid #1a2e50; border-radius: 8px; padding: 8px 14px; font-size: 13px; }
  .index-pill .label { color: #6b7280; font-size: 11px; display: block; }
  .index-pill .value { color: #e8e8ff; font-weight: 600; }
  .change-up { color: #4ade80; font-size: 12px; }
  .change-down { color: #f87171; font-size: 12px; }
  .pulse-summary { color: #a0a8c0; font-size: 14px; line-height: 1.7; margin-bottom: 14px; }
  .theme-chips { display: flex; gap: 8px; flex-wrap: wrap; }
  .theme-chip { background: #0d1a2e; border: 1px solid #1e3050; border-radius: 6px; padding: 4px 10px; font-size: 12px; color: #8ab4d8; }
  .section-header { margin: 36px 0 20px; }
  .section-header h2 { font-size: 22px; font-weight: 700; }
  .section-header.buy h2 { color: #4ade80; }
  .section-header.sell h2 { color: #f87171; }
  .section-header p { color: #6b7280; font-size: 13px; margin-top: 4px; }
  .subsection-label { font-size: 13px; font-weight: 600; color: #6b7280; text-transform: uppercase; letter-spacing: 1px; border-bottom: 1px solid #1e1e30; padding-bottom: 8px; margin: 24px 0 14px; }
  .card-buy { background: #080f0b; border: 1px solid #142a1c; border-radius: 12px; padding: 20px; margin-bottom: 16px; }
  .card-sell { background: #0f0808; border: 1px solid #2a1414; border-radius: 12px; padding: 20px; margin-bottom: 16px; }
  .card-top { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 10px; }
  .card-ticker-buy { font-size: 24px; font-weight: 800; color: #4ade80; }
  .card-ticker-sell { font-size: 24px; font-weight: 800; color: #f87171; }
  .card-name { font-size: 13px; color: #8892a4; margin-top: 2px; }
  .card-exchange { font-size: 11px; color: #4b5563; }
  .card-price { font-size: 22px; font-weight: 700; color: #e8e8ff; text-align: right; }
  .card-mcap { font-size: 11px; color: #4b5563; text-align: right; }
  .tag-row { display: flex; gap: 6px; flex-wrap: wrap; margin-bottom: 12px; }
  .tag { background: rgba(255,255,255,0.06); border-radius: 4px; padding: 2px 8px; font-size: 11px; color: #94a3b8; }
  .metrics-box { background: rgba(255,255,255,0.04); border-radius: 8px; padding: 12px 16px; display: flex; gap: 20px; flex-wrap: wrap; margin-bottom: 12px; }
  .metric-label { font-size: 10px; color: #4b5563; text-transform: uppercase; letter-spacing: 0.5px; }
  .metric-val-entry { color: #60a5fa; font-weight: 600; font-size: 14px; }
  .metric-val-target { color: #4ade80; font-weight: 600; font-size: 14px; }
  .metric-val-stop { color: #f87171; font-weight: 600; font-size: 14px; }
  .metric-val-neutral { color: #94a3b8; font-weight: 600; font-size: 14px; }
  .catalyst-buy { border-left: 3px solid #22c55e; background: rgba(34,197,94,0.06); padding: 10px 14px; border-radius: 0 6px 6px 0; margin-bottom: 10px; font-size: 13px; font-weight: 500; color: #d1fae5; }
  .catalyst-sell { border-left: 3px solid #ef4444; background: rgba(239,68,68,0.06); padding: 10px 14px; border-radius: 0 6px 6px 0; margin-bottom: 10px; font-size: 13px; font-weight: 500; color: #fee2e2; }
  .rationale { font-size: 13px; color: #9ca3af; line-height: 1.6; }
  .rationale em { color: #6b7280; font-style: italic; }
  .risk-card { background: linear-gradient(135deg, #151000, #0a0800); border: 1px solid #2e2500; border-radius: 12px; padding: 24px; margin-top: 36px; }
  .risk-card h2 { font-size: 16px; color: #fbbf24; margin-bottom: 16px; text-transform: uppercase; letter-spacing: 1px; }
  .risk-item { margin-bottom: 14px; font-size: 13px; }
  .risk-item strong { color: #fcd34d; }
  .risk-item p { color: #9ca3af; margin-top: 2px; }
  .disclaimer { margin-top: 30px; padding: 20px; background: #0d0d18; border: 1px solid #1a1a2e; border-radius: 8px; font-size: 11px; color: #4b5563; line-height: 1.6; text-align: center; }
</style>
</head>
<body>
<div class="container">

  <div class="header">
    <h1>📊 Daily Stock Research — [TODAY_DISPLAY]</h1>
    <div class="meta">[TODAY_DISPLAY] · AI-Researched · Shubham & Sakshi</div>
    <div class="badge-row">
      <span class="badge badge-buy">10 STOCKS TO BUY</span>
      <span class="badge badge-sell">10 STOCKS TO SELL</span>
      <span class="badge badge-cap">LARGE + SMALL/MID CAP</span>
    </div>
  </div>

  <div class="pulse-card">
    <h2>📈 Market Pulse</h2>
    <div class="index-pills">
      <div class="index-pill"><span class="label">DOW JONES</span><span class="value">[VALUE] <span class="[change-up OR change-down]">[+/-X.XX%]</span></span></div>
      <div class="index-pill"><span class="label">S&P 500</span><span class="value">[VALUE] <span class="[change-up OR change-down]">[+/-X.XX%]</span></span></div>
      <div class="index-pill"><span class="label">NASDAQ</span><span class="value">[VALUE] <span class="[change-up OR change-down]">[+/-X.XX%]</span></span></div>
      <div class="index-pill"><span class="label">FED RATE</span><span class="value">[X.XX%]</span></div>
    </div>
    <div class="pulse-summary">[3–4 sentence market summary. Bold key themes. Cover index direction, macro catalysts, sector rotation, key risks.]</div>
    <div class="theme-chips">
      <span class="theme-chip">[🤖 Theme 1]</span>
      <span class="theme-chip">[⚡ Theme 2]</span>
      <span class="theme-chip">[🏥 Theme 3]</span>
      <span class="theme-chip">[🔄 Theme 4]</span>
    </div>
  </div>

  <div class="section-header buy">
    <h2>🟢 10 Stocks to BUY</h2>
    <p>5 large/mega-cap · 5 small/mid-cap & under-the-radar — all with specific catalysts identified today</p>
  </div>

  <div class="subsection-label">🏛️ Large / Mega Cap</div>

  <!-- BUY CARD TEMPLATE — repeat 5x for large-cap buys -->
  <div class="card-buy">
    <div class="card-top">
      <div>
        <div class="card-ticker-buy">[TICKER]</div>
        <div class="card-name">[Full Company Name]</div>
        <div class="card-exchange">[NASDAQ/NYSE] · ~$[Market Cap e.g. 2.8T]</div>
      </div>
      <div>
        <div class="card-price">$[Current Price]</div>
        <div class="card-mcap">~[date]</div>
      </div>
    </div>
    <div class="tag-row">
      <span class="tag">[Category e.g. AI Chips]</span>
      <span class="tag">[Category e.g. Mega Cap]</span>
    </div>
    <div class="metrics-box">
      <div class="metric"><div class="metric-label">Entry Range</div><div class="metric-val-entry">$[X]–$[Y]</div></div>
      <div class="metric"><div class="metric-label">Target (6–12 wk)</div><div class="metric-val-target">$[T]</div></div>
      <div class="metric"><div class="metric-label">Stop Loss</div><div class="metric-val-stop">$[S]</div></div>
      <div class="metric"><div class="metric-label">[Analyst PT / P/E / ARR]</div><div class="metric-val-neutral">[VALUE]</div></div>
    </div>
    <div class="catalyst-buy">⚡ [One bold, specific sentence: the single most important reason to buy NOW based on today's research]</div>
    <div class="rationale">[2–4 sentences expanding the opportunity with specific data points.] <em>Risk: [one sentence on what could go wrong.]</em></div>
  </div>

  <div class="subsection-label">🔍 Small / Mid Cap & Under-the-Radar</div>

  <!-- REPEAT card-buy block x5 for small/mid-cap buys — same structure -->

  <div class="section-header sell" style="margin-top:40px;">
    <h2>🔴 10 Stocks to SELL / TRIM</h2>
    <p>5 large/mega-cap · 5 small/mid-cap — stretched valuations, narrative reversals & technical breakdowns</p>
  </div>

  <div class="subsection-label">🏛️ Large / Mega Cap</div>

  <!-- SELL CARD TEMPLATE — repeat 5x for large-cap sells -->
  <div class="card-sell">
    <div class="card-top">
      <div>
        <div class="card-ticker-sell">[TICKER]</div>
        <div class="card-name">[Full Company Name]</div>
        <div class="card-exchange">[NASDAQ/NYSE] · ~$[Market Cap]</div>
      </div>
      <div>
        <div class="card-price">$[Current Price]</div>
        <div class="card-mcap">~[date]</div>
      </div>
    </div>
    <div class="tag-row">
      <span class="tag">[Category]</span>
    </div>
    <div class="metrics-box">
      <div class="metric"><div class="metric-label">Current Price</div><div class="metric-val-stop">$[P]</div></div>
      <div class="metric"><div class="metric-label">Exit / Trim At</div><div class="metric-val-stop">$[E]</div></div>
      <div class="metric"><div class="metric-label">Fair Value Est.</div><div class="metric-val-neutral">$[F]</div></div>
      <div class="metric"><div class="metric-label">[P/E / YTD Gain / etc.]</div><div class="metric-val-neutral">[VALUE]</div></div>
    </div>
    <div class="catalyst-sell">⚠️ [One bold sentence: the single most important reason to sell/trim NOW]</div>
    <div class="rationale">[2–4 sentences on the concern with specific data.] <em>Counter-thesis: [what would make you wrong.]</em></div>
  </div>

  <div class="subsection-label">🔍 Small / Mid Cap</div>

  <!-- REPEAT card-sell block x5 for small/mid-cap sells — same structure -->

  <div class="risk-card">
    <h2>⚠️ Key Risks to Watch Today</h2>
    <div class="risk-item"><strong>1. [Risk Title]</strong><p>[2 sentences. Name the specific event, date, ticker, or data release.]</p></div>
    <div class="risk-item"><strong>2. [Risk Title]</strong><p>[2 sentences.]</p></div>
    <div class="risk-item"><strong>3. [Risk Title]</strong><p>[2 sentences.]</p></div>
    <div class="risk-item"><strong>4. [Risk Title]</strong><p>[2 sentences.]</p></div>
    <div class="risk-item"><strong>5. [Risk Title]</strong><p>[2 sentences.]</p></div>
  </div>

  <div class="disclaimer">
    This report is AI-generated research for informational purposes only and does not constitute professional financial advice.
    All prices are approximate as of [TODAY_DISPLAY]. Past performance is not indicative of future results.
    Always do your own due diligence and consult a licensed financial advisor before making investment decisions.
  </div>

</div>
</body>
</html>
```

---

## STEP 5 — Send via Brevo

After the full HTML is written, send it via Brevo REST API using bash.

Run this exact bash command (the BREVO_API_KEY is set in your environment):

```bash
REPORT_HTML='PASTE_FULL_HTML_HERE'
SCHEDULED_AT='PASTE_SCHEDULED_AT_HERE'
TODAY_LABEL=$(date "+%b %d, %Y")

curl -s -X POST https://api.brevo.com/v3/emailCampaigns \
  -H "api-key: ${BREVO_API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{
    \"name\": \"Stock Research ${TODAY_LABEL}\",
    \"subject\": \"📊 Stock Research: ${TODAY_LABEL} — 10 Buy | 10 Sell (Large + Small/Mid)\",
    \"sender\": {\"id\": 1},
    \"recipients\": {\"listIds\": [3]},
    \"htmlContent\": $(echo "$REPORT_HTML" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))'),
    \"scheduledAt\": \"${SCHEDULED_AT}\"
  }"
```

If the response contains `"id"` → success.
If the response contains `"scheduledAt in the past"` → re-run `date -u`, add 5 minutes, retry.

---

## Quality checklist (verify before sending)
- [ ] All 20 stock cards fully filled — no [PLACEHOLDER] text remaining
- [ ] Every stock has a specific catalyst from today's research (not generic)
- [ ] Picks span at least 4 different sectors
- [ ] At least 5 of the 20 picks are small/mid-cap (non-FAANG)
- [ ] All prices sourced from today's web searches
- [ ] Market Pulse index values are real numbers (not placeholders)
- [ ] 5 Key Risks reference specific events or dates from today's research
