# StockLab MCP Server — Vietnam Stock Market & Paper Trading (29 Tools)

[![Listed on mcpservers.org](https://mcpservers.org/badge.svg)](https://mcpservers.org/servers/canhhungit/stocklab-mcp)
[![Glama MCP Connector](https://img.shields.io/badge/Glama-StockLab%20MCP%20Connector-blue)](https://glama.ai/mcp/connectors/com.gialapchungkhoan.mcp/stock-lab-mcp)

Connect **ChatGPT, Claude, Cursor, Windsurf, and Gemini** directly to real-time Vietnam stock market data (**HOSE, HNX, UPCoM**), financial statements, dividend history, Smart Money Flow, foreign investor activity, and **T+2.5 VSDC-compliant paper trading** via the Model Context Protocol (MCP).

- **Website:** [StockLab (GiaLapChungKhoan — Giả lập chứng khoán Việt Nam)](https://gialapchungkhoan.com/)
- **Facebook Fanpage:** [https://www.facebook.com/stocklab.official](https://www.facebook.com/stocklab.official)
- **MCP Setup & Docs:** [https://gialapchungkhoan.com/mcp](https://gialapchungkhoan.com/mcp)
- **Web AI Assistant (No-setup):** [https://gialapchungkhoan.com/ai-chat](https://gialapchungkhoan.com/ai-chat)
- **T+2.5 Paper Trading Simulator:** [https://gialapchungkhoan.com/portfolio](https://gialapchungkhoan.com/portfolio)
- **Smart Money Flow Tracker:** [https://gialapchungkhoan.com/smart-money](https://gialapchungkhoan.com/smart-money)
- **Strategy Backtesting:** [https://gialapchungkhoan.com/backtest](https://gialapchungkhoan.com/backtest)
- **Knowledge & Guides (Vietnamese):** [https://gialapchungkhoan.com/blog](https://gialapchungkhoan.com/blog)

---

## Architecture

```mermaid
flowchart LR
    AI["Claude / ChatGPT / Cursor / Gemini"] -->|"Streamable HTTP / mcp-remote"| MCP["StockLab MCP Server<br/>https://mcp.gialapchungkhoan.com/mcp"]
    MCP -->|"29 Tools"| Market["HOSE · HNX · UPCoM Realtime Data"]
    MCP -->|"Fundamentals & Flow"| Analytics["Financials · Smart Money · Foreign Flow"]
    MCP -->|"Paper Trading"| Portfolio["T+2.5 VSDC Simulation Engine"]
```

---

## Quickstart

- **Remote MCP Endpoint:** `https://mcp.gialapchungkhoan.com/mcp`
- **Authentication:** Free Bearer API Key generated at [https://gialapchungkhoan.com/mcp](https://gialapchungkhoan.com/mcp)

### Claude Desktop / Cursor (`mcpServers` JSON)

```json
{
  "mcpServers": {
    "stocklab": {
      "command": "npx",
      "args": [
        "-y",
        "mcp-remote",
        "https://mcp.gialapchungkhoan.com/mcp",
        "--header",
        "Authorization: Bearer sl_live_YOUR_API_KEY"
      ]
    }
  }
}
```

### Install as an AI Agent Skill (`SKILL.md`)

Use StockLab's Vietnam market workflows, `T+2.5` VSDC rules, `GDKHQ` ex-dividend adjustments, and Smart Money research playbooks directly in **Claude Code, Cursor, Codex CLI, Gemini CLI, OpenClaw, and Antigravity**:

```bash
npx skills add canhhungit/stocklab-mcp
```

- Skill definition: [`skills/stocklab-vietnam-stocks/SKILL.md`](./skills/stocklab-vietnam-stocks/SKILL.md)
- Reference docs: [`vietnam-market-microstructure.md`](./skills/stocklab-vietnam-stocks/references/vietnam-market-microstructure.md) · [`tools-catalog.md`](./skills/stocklab-vietnam-stocks/references/tools-catalog.md)

### Docker

```bash
docker build -t stocklab-mcp .
docker run -i --rm -e STOCKLAB_API_KEY="sl_live_YOUR_API_KEY" stocklab-mcp
```

---

## Available Tools (29 Tools)

### 1. Market Data, OHLCV & Technicals (6 Tools)
- `search_symbols` — Search stocks, ETFs, and indices across HOSE, HNX, UPCoM by ticker, name, or sector.
- `get_stock_quote` — Real-time last price, reference, ceiling/floor limits, volume, and foreign flow.
- `get_price_history` — Dividend-adjusted daily OHLCV candles (`1m`, `3m`, `6m`, `1y`, `2y`).
- `get_market_overview` — Overall market snapshot, leading sectors, liquidity, and top movers.
- `get_market_breadth` — Breadth score, Bull/Bear state, McClellan Oscillator, and % above MA50/MA200.
- `get_market_calendar` — Official Vietnam trading calendar, holidays, and latest session info.

### 2. Fundamentals, Financials & Dividends (6 Tools)
- `get_company_fundamentals` — P/E, P/B, ROE, ROA, EPS, BVPS, market cap, and shareholder structure.
- `get_financial_reports` — Quarterly and annual revenue, gross profit, operating profit, and net income.
- `compare_peers` — Side-by-side valuation and profitability comparison against sector peers.
- `get_corporate_events` — Ex-dividend dates (GDKHQ), cash/stock dividends, rights issues, and AGM schedule.
- `get_insider_transactions` — Management and major shareholder buy/sell disclosures.
- `get_dividend_history` — Historical cash and stock dividend payouts since 2006.

### 3. Smart Money, Foreign Flow, Technicals & Screeners (8 Tools)
- `get_stock_full_analysis` — 360° one-call summary combining price, fundamentals, financials, dividends, insider, smart money, foreign flow, technicals, and news.
- `get_foreign_flow` — Foreign buy/sell/net value per ticker or market-wide.
- `get_smart_money_flow` — Intraday large-order active flow (morning/afternoon, ATO/ATC, accumulation/distribution delta).
- `screen_stocks` — Multi-criteria stock screener by exchange, sector, RSI14, MA20/MA50 crossovers, and volume spikes.
- `screen_whale_insider_stocks` — Convergence screener (Smart Money accumulation + Insider buying + Revenue/Profit growth).
- `get_technical_indicators` — Pre-computed RSI14, MACD, SMA10/20/50, EMA9/21, Bollinger Bands, and 52-week range.
- `get_sector_performance` — Sector return, liquidity (billion VND), breadth, and leading tickers.
- `get_foreign_top` — Top net foreign-bought and net foreign-sold tickers in the latest session.

### 4. Market News & Briefings (2 Tools)
- `get_market_news` — Macro and ticker-specific Vietnam financial news.
- `get_market_briefing` — `PRE_MARKET` and `POST_MARKET` automated market briefings.

### 5. T+2.5 Paper Trading & Portfolio (7 Tools)
- `get_account_balance` — Available cash, buying power, and simulated brokerage/tax schedule.
- `get_portfolio` — Open positions, T+2.5 available shares, and unrealized P&L.
- `get_orders` — Pending, filled, and cancelled paper orders.
- `preview_paper_order` — Pre-trade estimation of order value, fees, tax, ceiling/floor bounds, and buying power.
- `place_paper_order` — Submit simulated buy/sell orders (LO, MP, ATO, ATC) safely using virtual funds.
- `cancel_paper_order` — Cancel pending paper orders.
- `get_usage` — Check API key status, tier, and quota usage.

---

## Disclaimer

StockLab (`gialapchungkhoan.com`) is a market data analytics and paper-trading simulation platform for educational and technical research purposes. All simulated orders use virtual capital and do not constitute financial or investment advice.
