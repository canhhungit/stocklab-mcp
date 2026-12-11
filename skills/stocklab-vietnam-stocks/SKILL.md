---
name: stocklab-vietnam-stocks
description: Analyzes Vietnam equities across HOSE, HNX, and UPCoM, tracks intraday Smart Money and foreign investor flow, audits fundamentals and GDKHQ ex-dividend adjustments, and executes VSDC T+2.5 paper-trading workflows via StockLab MCP. Use when the user asks about Vietnam stocks, VN-Index, VN30, HOSE/HNX/UPCoM tickers, T+2.5 settlement, Smart Money flow, stock screening, or paper trading.
summary: Analyze Vietnam stocks (HOSE, HNX, UPCoM), Smart Money flow, fundamentals, and simulate VSDC T+2.5 paper trading with StockLab MCP.
version: 1.0.0
tags:
  - vietnam-stocks
  - paper-trading
  - stock-market
  - quantitative-finance
  - mcp
  - hose-hnx
keywords:
  - Vietnam stock market
  - VN-Index
  - HOSE HNX UPCoM
  - T+2.5 settlement
  - Smart Money flow
  - StockLab MCP
use_cases:
  - Run 360-degree fundamental, financial, dividend, and technical equity analysis on Vietnam tickers
  - Screen Smart Money active accumulation, insider transactions, and foreign investor flow
  - Simulate VSDC T+2.5 paper orders with ceiling/floor checks, tick sizes, and order-book slippage
---

# StockLab Vietnam Stocks & T+2.5 Paper Trading

Turn your AI agent into a Vietnam equity research analyst and VSDC **T+2.5** paper-trading assistant covering **HOSE, HNX, and UPCoM**.

This skill works in two modes:
1. **Connected Mode (with StockLab MCP):** Calls the 29 live market-data, fundamental, Smart Money, screener, and paper-trading tools documented in `references/tools-catalog.md`.
2. **Standalone Mode (Domain Rules):** Applies exact Vietnam exchange microstructure, VSDC T+2.5 settlement schedules, and ex-dividend (`GDKHQ`) reference-price formulas from `references/vietnam-market-microstructure.md`.

---

## Workflow 1: 360-Degree Single-Ticker Research (`HOSE` / `HNX` / `UPCoM`)

Use this workflow when the user asks to analyze a Vietnam stock (for example: `FPT`, `VCB`, `HPG`, `MWG`, `SSI`, `VNM`).

1. **Resolve Ticker & Session Context**
   - Call `search_symbols` if the user provides a company name instead of a 3-letter ticker.
   - Call `get_market_calendar` to confirm whether the market is in a live session, lunch break, or after-hours.
2. **Fetch Full Fundamental, Price & Flow Picture**
   - Call `get_stock_full_analysis` for a 360-degree snapshot, or compose `get_stock_quote`, `get_company_fundamentals`, `get_financial_reports`, `get_dividend_history`, `compare_peers`, and `get_technical_indicators`.
3. **Present Structured Research Output**
   Organize findings into these five sections:
   - **Price & Exchange Bounds:** Last/close price, reference price, ceiling/floor band (`HOSE ±7%`, `HNX ±10%`, `UPCoM ±15%`), liquidity, and foreign net flow.
   - **Valuation & Profitability:** `P/E`, `P/B`, `EPS`, `BVPS`, `ROE`, `ROA`, and sector peer comparison.
   - **Earnings Trend:** Revenue, gross profit, operating profit, and net income across the latest 4 quarters or fiscal years.
   - **Dividends & Upcoming Events (`GDKHQ`):** Cash/stock dividend track record and upcoming corporate actions (`get_corporate_events`).
   - **Technical Regime & Risks:** `RSI14`, `MACD`, `SMA10/20/50`, `EMA9/21`, Bollinger Bands, 52-week range, and key downside risks.

---

## Workflow 2: Smart Money, Insider & Foreign Flow Convergence

Use this workflow when the user asks where institutional or foreign capital is flowing, or asks to screen stocks.

1. **Market-Wide Snapshot**
   - Call `get_market_overview`, `get_market_breadth`, and `get_sector_performance` to identify leading sectors and overall risk-on/risk-off breadth (McClellan Oscillator, `% above MA50/MA200`).
2. **Foreign & Smart Money Leaders**
   - Call `get_foreign_top` to inspect top net foreign-bought and net foreign-sold tickers.
   - Call `screen_whale_insider_stocks` to find convergence candidates combining Smart Money accumulation, insider buying, and revenue/profit growth.
   - For custom technical/fundamental filters, call `screen_stocks`.
3. **Single-Ticker Tape Reading**
   - Call `get_smart_money_flow`, `get_foreign_flow`, and `get_insider_transactions` on shortlisted tickers.
   - Compare morning vs. afternoon active buy/sell delta and `ATO`/`ATC` imbalances to distinguish sustained accumulation from intraday bull-trap distribution (`keo xa`).

---

## Workflow 3: VSDC `T+2.5` Paper-Trading Execution Protocol

Follow every step below before submitting any simulated order. Never skip `preview_paper_order`.

1. **Validate Market Rules & Trading Hours (`UTC+7`)**
   - Consult `references/vietnam-market-microstructure.md` for session windows (`09:00–11:30` and `13:00–15:00`), valid order types (`ATO`, `LO`, `MP`, `ATC` on HOSE; `LO`, `MTL`, `MAK`, `MOK`, `ATC`, `PLO` on HNX; `LO` on UPCoM), `100`-share board lots, and exchange tick sizes.
2. **Check Account Balance & `T+2.5` Settlement Availability**
   - Call `get_account_balance` to verify available cash and buying power.
   - Call `get_portfolio` and `get_orders` to verify settled quantity. Remember: shares bought on trade day `T` clear before the afternoon session (`13:00` ICT) on `T+2` and cannot be sold earlier.
3. **Mandatory Pre-Trade Preview**
   - Call `preview_paper_order` with ticker, side (`BUY`/`SELL`), order type, quantity (multiple of `100`), and limit price (if `LO`).
   - Show the user a clear preview table: estimated order value, brokerage fee, `0.1%` personal income tax on sell value, ceiling/floor price compliance, and expected 3-level order-book slippage.
4. **Explicit User Confirmation**
   - Ask the user to confirm before calling `place_paper_order`.
   - Use `cancel_paper_order` only when the user asks to cancel a pending order.
5. **Virtual Capital Disclosure**
   - Always clarify that `StockLab` paper orders execute on virtual simulation funds only.

---

## Workflow 4: Ex-Dividend (`GDKHQ`) & Backtest Reality Check

When analyzing historical price drops or preparing a quantitative backtest:
1. Call `get_corporate_events` and `get_dividend_history` to check whether a sharp overnight gap occurred on an ex-dividend date (`Ngay GDKHQ`).
2. Use `get_price_history` for dividend-adjusted OHLCV series rather than unadjusted prices.
3. Apply the official reference-price adjustment formula in `references/vietnam-market-microstructure.md` before evaluating strategy drawdowns or breakouts.

---

## Boundaries & Accuracy Rules

- **No Fabricated Market Data:** If StockLab MCP tools are not connected in the current session, state clearly that live quotes and fundamentals require an active StockLab MCP connection (`references/tools-catalog.md`) and limit your response to Vietnam market rules, calculation formulas, and workflow guidance.
- **No Investment Advice:** Present all analysis, screeners, and paper-trading outputs strictly for educational and technical research purposes.
