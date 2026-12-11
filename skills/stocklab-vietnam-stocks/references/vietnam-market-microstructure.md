# Vietnam Stock Market Microstructure & Rules Reference

## 1. Exchange Comparison (`HOSE`, `HNX`, `UPCoM`)

| Feature | HOSE | HNX | UPCoM |
| :--- | :--- | :--- | :--- |
| **Daily Price Band** | `±7%` | `±10%` | `±15%` |
| **Reference Price Basis** | Prior session close price | Prior session close price | Prior session volume-weighted average price |
| **Board Lot Size** | `100` shares | `100` shares | `100` shares |
| **Order Types** | `ATO`, `LO`, `MP`, `ATC` | `LO`, `MTL`, `MAK`, `MOK`, `ATC`, `PLO` | `LO` (continuous session only) |
| **Tick Size (`< 10,000 VND`)** | `10 VND` | `100 VND` | `100 VND` |
| **Tick Size (`10,000 – 49,950 VND`)** | `50 VND` | `100 VND` | `100 VND` |
| **Tick Size (`>= 50,000 VND`)** | `100 VND` | `100 VND` | `100 VND` |

---

## 2. Trading Hours (Vietnam Time, `UTC+7`)

| Session Window | HOSE | HNX | UPCoM |
| :--- | :--- | :--- | :--- |
| **09:00 – 09:15** | Opening Periodic Auction (`ATO`, `LO`) | Continuous Matching (`LO`, `MTL`, `MAK`, `MOK`) | Continuous Matching (`LO`) |
| **09:15 – 11:30** | Continuous Matching (`LO`, `MP`) | Continuous Matching (`LO`, `MTL`, `MAK`, `MOK`) | Continuous Matching (`LO`) |
| **11:30 – 13:00** | Lunch Break (no matching) | Lunch Break (no matching) | Lunch Break (no matching) |
| **13:00 – 14:30** | Continuous Matching (`LO`, `MP`) | Continuous Matching (`LO`, `MTL`, `MAK`, `MOK`) | Continuous Matching (`LO`) |
| **14:30 – 14:45** | Closing Periodic Auction (`ATC`, `LO`) | Closing Periodic Auction (`ATC`, `LO`) | Continuous Matching (`LO`) |
| **14:45 – 15:00** | Closed | Post-Close Matching (`PLO`) | Continuous Matching (`LO`) |

---

## 3. VSDC `T+2.5` Settlement Cycle

Under Vietnam Securities Depository and Clearing Corporation (**VSDC**) rules:
- **Trade Date (`T`):** Order executes and cash/shares are locked.
- **Settlement (`T+2` Morning / Before `13:00` ICT):** Purchased securities and net sell proceeds settle into the investor's account before the `13:00` afternoon session begins on `T+2` (business days only, excluding weekends and Vietnam market holidays).
- **Practical Examples:**
  - Buy on **Monday** (`T`) -> shares become tradable on **Wednesday afternoon (`13:00` ICT)**.
  - Buy on **Thursday** (`T`) -> shares become tradable on **Monday afternoon (`13:00` ICT)**.
  - Buy on **Friday** (`T`) -> shares become tradable on **Tuesday afternoon (`13:00` ICT)**.

Why generic `T+0` paper-trading simulators diverge from live Vietnam trading:
1. Buying power and share locks behave differently when capital/inventory is tied up for `2.5` sessions.
2. Intraday reversals cannot be exited on the same day or `T+1` unless already holding settled inventory (`hang san`).

---

## 4. Ex-Dividend (`Ngày GDKHQ`) Reference Price Adjustment

On the ex-rights/ex-dividend date (**Ngày Giao Dịch Không Hưởng Quyền — `GDKHQ`**), the exchange adjusts the reference price downward so shareholders do not receive a free arbitrage windfall:

```text
P_ref_adjusted = (P_close + P_issue * R - C) / (1 + S + R)
```

Where:
- `P_close`: Reference/closing price of the trading day immediately before `GDKHQ` (VND/share)
- `C`: Cash dividend per share (VND/share)
- `S`: Stock dividend or bonus-share ratio (e.g., `0.20` for `20%` stock dividend)
- `R`: Rights-issue subscription ratio (e.g., `0.25` for `4:1` rights issue)
- `P_issue`: Subscription price per new share in the rights issue (VND/share)

Round `P_ref_adjusted` to the nearest valid exchange tick size. Cash dividends are subject to a `5%` personal income tax withheld at payout.

---

## 5. Transaction Fees & Sell Tax

- **Personal Income Tax (PIT) on Securities Transfer:** `0.1%` of gross sell value (charged on **SELL** executions only).
- **Brokerage Commission:** Typically `0.10%` to `0.25%` of gross trade value on both **BUY** and **SELL** executions, depending on brokerage tier.
- **Stock-Dividend / Bonus-Share Sale PIT:** An additional `5%` tax applies on par value (`10,000 VND/share`) or transfer value when selling stock dividends, per current Vietnam tax rules.
