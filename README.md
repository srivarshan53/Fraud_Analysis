# Mobile-Money Fraud Analytics: Rule Evaluation on PaySim

An end-to-end fraud analytics project built in **Databricks**: an incremental medallion pipeline (bronze → silver → gold), SQL analysis, and a **Tableau** dashboard. It ends in a recommendation to leadership: replace the company's fraud rule with one that cuts fraud losses by about **99%**.

**Live dashboard:** [Tableau Public](https://public.tableau.com:9443/views/Mobile-MoneyFraudAnalyticsRuleEvaluationPaySim/FraudAtGlance?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

---

## The business problem

A mobile-money company (think M-Pesa: phone wallets used to transfer, pay and cash out) is losing money to **account-takeover fraud**. A fraudster gets into a customer's wallet, **transfers** the balance to a mule wallet, then **cashes it out** at an agent. Once the cash is out, the money is gone.

The company's only defense is a rule that flags large transfers. Leadership asked:

> *"How much is fraud costing us, is our current rule good enough, and if not, what should replace it?"*

The core tension: blocking every transaction stops all fraud but kills the business. A good rule catches the most fraud for the least friction to honest customers.

### Stakeholders

| Stakeholder | What they need |
|---|---|
| Risk / fraud operations | Proof of how the current rule performs and a better rule |
| Finance | Total fraud cost and the savings from a new rule |
| Product / growth | Assurance a new rule won't drive away good customers |
| Leadership | A clear "under control or not" answer and a plan |

---

## Questions answered

| # | Question |
|---|---|
| Q1 | How much money is lost to fraud, and what share of volume is that? |
| Q2 | Which transaction types does fraud occur in? |
| Q3 | Is fraud concentrated by amount? |
| Q4 | Does fraud follow a time pattern? |
| Q5 | How do account balances behave in fraud vs. legitimate transactions? |
| Q6 | How well does the current rule perform? |
| Q7 | What alternative rules work better, and at what cost in false alarms? |
| Q8 | What would switching rules save per year? |

---

## Architecture

```
PaySim CSV
   │  split into 31 daily files (Python), delivered on a schedule
   ▼
Unity Catalog Volume (landing/)
   │  Auto Loader: loads only new files
   ▼
BRONZE  bronze_transactions      raw data + source file + load time
   │  incremental streaming table
   ▼
SILVER  silver_transactions      clean names, derived columns, data quality flags,
   │                             expectations (warn-only)
   ▼
GOLD    daily_fraud_kpis         one row per day          → Q1, Q4
        fraud_by_segment         day × hour × type × band → Q2–Q5
        rule_evaluation          one row per rule         → Q6–Q8
   │
   ▼
Tableau dashboard (3 pages)
```

**Tools:** Databricks (Unity Catalog Volumes, Lakeflow Declarative Pipelines, Auto Loader, streaming tables, materialized views, data quality expectations), SQL, PySpark, Tableau.

**Design choices:**
- **Daily file delivery** simulates data arriving over time, so the pipeline is genuinely incremental. Auto Loader processes only new files, and every row is traceable to its source file.
- **Silver keeps every row** and adds flag columns for data quality issues instead of dropping rows. The unusual rows include real fraud attempts.
- **Gold stores counts and amounts, not pre-computed rates**, so rates are always calculated from totals in the BI layer and never averaged incorrectly.

---

## Data

**Source:** [PaySim synthetic mobile-money dataset (Kaggle)](https://www.kaggle.com/datasets/ealaxi/paysim1). About 6.36M transactions over 31 days, simulated from real mobile-money logs. No real customers are included. The data is not stored in this repo.

### Data quality findings (EDA)

| Check | Finding | Action in silver |
|---|---|---|
| Nulls / duplicates | None | — |
| Step range | Steps 1–743 (31 days of hours) | Derived `day` and `hour_of_day` |
| Zero amounts | 16 cash-outs with amount 0, all fraud attempts on already-empty accounts | Kept; flagged `is_zero_amount` |
| Customer balance math | Old balance ± amount ≠ new balance in 59.4% of rows | Kept; flagged |
| Counterparty balance math | Mismatch in 52.1% of rows | Kept; flagged |
| Amount > customer balance | 29 fraud rows where money moved despite insufficient funds | Kept; flagged `is_overspend` |
| Counterparty balance not updated | 1,542,991 rows, 89% of them merchant payments (merchant balances are not tracked) | Kept; flagged |
| Amount distribution | Strongly right-skewed (mean 179,862 vs. median 74,872) | Six amount bands that widen with size |

### Key business-logic findings

- **Each theft appears twice:** a fraud TRANSFER and a matching fraud CASH_OUT of the same amount. Summing all fraud rows double-counts losses, so **fraud loss is counted once per theft, at the TRANSFER**.
- **The documented rule and the implemented rule differ:** the rule is documented as "flag transfers above 200,000", but only 16 transactions are flagged while more than 40,000 transfers exceed 200,000.
- **PaySim caps fraud transfers at 10,000,000**, so large thefts are split into several 10M transfers.

---

## Results

### Q1: How big is the problem?
- **4,097 thefts** in 31 days, totalling **~6.07 billion** (amounts are in PaySim's generic money units).

### Q2–Q5: Where fraud happens
- **Q2:** fraud occurs **only in TRANSFER and CASH_OUT**. Payments, cash-ins and debits are never fraudulent, so rules only need to check about 44% of transactions.
- **Q3:** fraud concentrates at high amounts. The **1M+ band** holds about 5.27B of the 6.07B lost.
- **Q4:** the fraud *rate* on transfers peaks at about **71% at hour 4**. Honest transfers almost stop at night, while fraud does not.
- **Q5:** **96% of fraud cases empty the customer's account**. Transfers that empty the account are about **32× more likely** to be fraud (1.72% vs. 0.054%).

### Q6: The current rule

| Rule | Flagged transfers | Fraud cases caught (recall) | Precision | Share of stolen money stopped |
|---|---|---|---|---|
| A. Current rule, as implemented | 16 | 0.39% | 100% | 1.28% |
| B. Current rule, as documented (>200k) | 409,110 | 66.88% | 0.67% | 98.17% |

As implemented, the rule lets about **5.99B of the 6.07B** through. If it worked as documented, it would flag about 77% of all transfers, with precision below the base fraud rate.

### Q7: Alternative rules

| Rule | Recall | Precision | Notes |
|---|---|---|---|
| C. Account emptied | 96.02% | 1.72% | Strong signal, but misses large split thefts |
| D. Account emptied + amount > 200k | 62.90% | 1.36% | Hypothesis failed: honest customers who empty accounts also send large amounts |
| E. Counterparty balance not updated | 98.90% | 97.57% | **Simulator artifact. Not deployable** |
| **F. Account emptied OR amount at the per-transfer maximum** | **~99.6%** | **~1.8%** | **Recommended** |

**Why rule E is rejected:** it looks nearly perfect only because PaySim does not update the mule wallet's balance in its fraud records. In a real system the receiving wallet's balance always goes up, so this rule would catch almost nothing in production. It is shown as a benchmark for what better data could achieve.

### Q8: Savings
Annualised from 31 days (assumes the simulated month is typical):

| Rule | Est. annual savings vs. today | Est. honest customers flagged per year |
|---|---|---|
| **F** | **~69.9B** | **~2.66M** |
| B | ~69.2B | ~4.78M |
| C | ~52.8B | ~2.65M |

Rule F saves about as much as the documented rule while flagging **about half as many honest customers**.

---

## Recommendation

**Replace the current rule with rule F (account emptied OR transfer at the per-transaction maximum), and use step-up verification (such as an OTP) instead of blocking.**

- **Impact:** monthly fraud loss falls from about **5.99B to 53M (~99% reduction)**, an estimated **~69.9B per year**.
- **Trade-off:** about **43% of transfers** (~226,000 honest customers per month) would need a quick verification step. That is significant friction.
- **Next step:** reduce friction with signals PaySim does not contain, such as customer history, device and transaction velocity. Rule E's results show how much room there is to improve with better data.

---

## Assumptions and limitations

- **Synthetic data:** PaySim is simulated, so findings describe the simulation, not a real company.
- **Full reimbursement:** the company refunds every victim, so fraud loss is the company's direct cost. This is an upper bound if real reimbursement is partial; rule rankings do not change.
- **Flagged = blocked or verified:** a flagged transfer is assumed to be stopped before money leaves.
- **Fees excluded:** PaySim has no fee data.
- **Hour of day** assumes step 1 starts at midnight.
- **Column naming:** `customer_*` is the account that initiated the transaction and `counterparty_*` is the other party. In CASH_IN, wallet money flows from the counterparty (agent) to the customer, so balance checks reverse direction for that type.
- **Annual figures** assume the 31 simulated days represent a typical month.

---

## Repository structure

```
paysim-fraud-analytics/
├── README.md
├── pipeline/
│   ├── 01_bronze.sql
│   ├── 02_silver.sql
│   ├── 03_gold_daily_fraud_kpis.sql
│   ├── 04_gold_fraud_by_segment.sql
│   └── 05_gold_rule_evaluation.sql
├── notebooks/
│   └── land_daily_files.py      # splits the CSV into daily files and delivers them on a schedule
├── analysis/
│   ├── eda_queries.sql          # EDA and validation queries, with findings
│   └── rule_savings.sql         # Q8 annual savings
└── docs/
    ├── project_brief.pdf
    └── data_exploration.pdf
```

## How to reproduce

1. Download the [PaySim dataset](https://www.kaggle.com/datasets/ealaxi/paysim1) and load it into a Databricks table.
2. Create a Unity Catalog Volume and run `notebooks/land_daily_files.py` to deliver daily files into `landing/`.
3. Create a Lakeflow Declarative Pipeline with the files in `pipeline/` and run it.
4. Run the queries in `analysis/` to validate and explore.
5. Export the gold tables to CSV and connect them to Tableau.
