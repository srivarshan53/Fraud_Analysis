CREATE OR REFRESH STREAMING TABLE bronze_transactions
COMMENT 'Raw PaySim transactions, loaded incrementally from daily CSV files'
AS SELECT
  *,
  _metadata.file_path  AS source_file,
  current_timestamp()  AS ingested_at
FROM STREAM read_files(
  '/Volumes/my-projects/fraud-analysis/raw_files/landing/day_*/',
  format => 'csv',
  header => true
);

CREATE OR REFRESH STREAMING TABLE silver_transactions (
  CONSTRAINT valid_amount      EXPECT (amount >= 0),
  CONSTRAINT valid_type        EXPECT (type IN ('CASH_IN', 'CASH_OUT', 'DEBIT', 'PAYMENT', 'TRANSFER')),
  CONSTRAINT valid_fraud_label EXPECT (is_fraud IN (0, 1)),
  CONSTRAINT valid_step        EXPECT (step BETWEEN 1 AND 743)
)
COMMENT 'Cleaned PaySim transactions with derived columns and data quality flags. customer = account that initiated the transaction; counterparty = the other party (merchant, agent, bank or another customer).'
AS SELECT
  -- 1. Original columns, renamed
  step,
  type,
  amount,
  nameOrig        AS customer_id,
  oldbalanceOrg   AS customer_old_balance,
  newbalanceOrig  AS customer_new_balance,
  nameDest        AS counterparty_id,
  oldbalanceDest  AS counterparty_old_balance,
  newbalanceDest  AS counterparty_new_balance,
  isFraud         AS is_fraud,
  isFlaggedFraud  AS is_flagged_fraud,

  -- 2. Time columns
  CAST(CEIL(step / 24) AS INT)  AS day,
  (step - 1) % 24               AS hour_of_day,

  -- 3. Amount band
  CASE
    WHEN amount < 10000    THEN '1. <10k'
    WHEN amount < 50000    THEN '2. 10k-50k'
    WHEN amount < 100000   THEN '3. 50k-100k'
    WHEN amount < 200000   THEN '4. 100k-200k'
    WHEN amount < 1000000  THEN '5. 200k-1M'
    ELSE                        '6. 1M+'
  END AS amount_band,

  -- 4. Data quality flags (TRUE = issue present)
  amount = 0 AS is_zero_amount,

  ABS(newbalanceOrig -
      CASE WHEN type = 'CASH_IN' THEN oldbalanceOrg + amount
           ELSE oldbalanceOrg - amount END) >= 0.01
    AS customer_balance_mismatch,

  ABS(newbalanceDest -
      CASE WHEN type = 'CASH_IN' THEN oldbalanceDest - amount
           ELSE oldbalanceDest + amount END) >= 0.01
    AS counterparty_balance_mismatch,

  (type <> 'CASH_IN'
   AND amount > oldbalanceOrg
   AND ABS(oldbalanceDest - newbalanceDest) >= 0.01)
    AS is_overspend,

  (ABS(oldbalanceOrg - newbalanceOrig) >= 0.01
   AND ABS(oldbalanceDest - newbalanceDest) < 0.01)
    AS counterparty_balance_not_updated,

  -- 5. Lineage
  source_file,
  ingested_at

FROM STREAM(bronze_transactions);




CREATE OR REFRESH MATERIALIZED VIEW daily_fraud_kpis
COMMENT 'Daily transaction and fraud KPIs. Fraud loss = fraud TRANSFERs only (each theft counted once).'
AS SELECT
  day,

  -- Overall activity
  COUNT(*)                                                         AS total_transactions,
  ROUND(SUM(amount), 2)                                            AS total_volume,

  -- Fraud (counted once per theft, at the TRANSFER)
  SUM(CASE WHEN is_fraud = 1 AND type = 'TRANSFER' THEN 1 ELSE 0 END)       AS fraud_thefts,
  ROUND(SUM(CASE WHEN is_fraud = 1 AND type = 'TRANSFER' THEN amount ELSE 0 END), 2)
                                                                   AS gross_fraud_loss,

  -- Rates
  ROUND(100.0 * SUM(CASE WHEN is_fraud = 1 AND type = 'TRANSFER' THEN 1 ELSE 0 END)
        / COUNT(*), 4)                                             AS fraud_rate_count_pct,
  ROUND(100.0 * SUM(CASE WHEN is_fraud = 1 AND type = 'TRANSFER' THEN amount ELSE 0 END)
        / SUM(amount), 4)                                          AS fraud_rate_value_pct,

  -- Current rule (baseline A)
  SUM(is_flagged_fraud)                                            AS flagged_by_current_rule

FROM silver_transactions
GROUP BY day;



CREATE OR REFRESH MATERIALIZED VIEW fraud_by_segment
COMMENT 'Fraud by day, hour, type, amount band and balance patterns. Counts and amounts only: compute rates from sums in the BI tool.'
AS SELECT
  -- Segment columns (what we slice by)
  day,
  hour_of_day,
  type,
  amount_band,

  -- Q5: balance-pattern flags
  (type <> 'CASH_IN'
   AND customer_old_balance > 0
   AND customer_new_balance < 0.01)       AS customer_account_emptied,
  counterparty_balance_not_updated,

  -- Measures (what we count)
  COUNT(*)                                AS total_transactions,
  ROUND(SUM(amount), 2)                   AS total_amount,
  SUM(is_fraud)                           AS fraud_transactions,
  SUM(CASE WHEN is_fraud = 1 AND type = 'TRANSFER' THEN 1 ELSE 0 END)           AS fraud_cases,
  ROUND(SUM(CASE WHEN is_fraud = 1 AND type = 'TRANSFER' THEN amount ELSE 0 END), 2)
                                          AS fraud_loss

FROM silver_transactions
GROUP BY ALL;



CREATE OR REFRESH MATERIALIZED VIEW rule_evaluation
COMMENT 'Scorecard per fraud rule, evaluated on TRANSFERs (one fraud case per theft). Rule E uses a PaySim artifact and is for comparison only.'
AS
WITH transfers AS (
  SELECT
    is_fraud,
    amount,
    is_flagged_fraud,
    (customer_old_balance > 0 AND customer_new_balance < 0.01) AS account_emptied,
    counterparty_balance_not_updated
  FROM silver_transactions
  WHERE type = 'TRANSFER'
),

rule_flags AS (
  SELECT 'A. Current rule (as implemented)' AS rule_name,
         is_flagged_fraud = 1               AS flagged,
         is_fraud, amount
  FROM transfers

  UNION ALL
  SELECT 'B. Current rule (as documented)',
         amount > 200000,
         is_fraud, amount
  FROM transfers

  UNION ALL
  SELECT 'C. Account emptied',
         account_emptied,
         is_fraud, amount
  FROM transfers

  UNION ALL
  SELECT 'D. Account emptied + amount > 200k',
         account_emptied AND amount > 200000,
         is_fraud, amount
  FROM transfers

  UNION ALL
  SELECT 'E. Counterparty not updated (PaySim artifact)',
         counterparty_balance_not_updated,
         is_fraud, amount
  FROM transfers

  UNION ALL
  SELECT 'F. Account emptied OR amount at max (10M)',
         account_emptied OR amount = 10000000,
         is_fraud, amount
  FROM transfers
)

SELECT
  rule_name,

  -- Counts
  SUM(CASE WHEN flagged THEN 1 ELSE 0 END)                         AS flagged_transfers,
  SUM(CASE WHEN flagged AND is_fraud = 1 THEN 1 ELSE 0 END)        AS fraud_caught,
  SUM(CASE WHEN NOT flagged AND is_fraud = 1 THEN 1 ELSE 0 END)    AS fraud_missed,
  SUM(CASE WHEN flagged AND is_fraud = 0 THEN 1 ELSE 0 END)        AS honest_flagged,

  -- Money
  ROUND(SUM(CASE WHEN flagged AND is_fraud = 1 THEN amount ELSE 0 END), 2)     AS money_caught,
  ROUND(SUM(CASE WHEN NOT flagged AND is_fraud = 1 THEN amount ELSE 0 END), 2) AS net_fraud_loss,

  -- Rates
  ROUND(100.0 * SUM(CASE WHEN flagged AND is_fraud = 1 THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN flagged THEN 1 ELSE 0 END), 0), 2)  AS precision_pct,
  ROUND(100.0 * SUM(CASE WHEN flagged AND is_fraud = 1 THEN 1 ELSE 0 END)
        / SUM(is_fraud), 2)                                        AS recall_pct,
  ROUND(100.0 * SUM(CASE WHEN flagged AND is_fraud = 1 THEN amount ELSE 0 END)
        / SUM(CASE WHEN is_fraud = 1 THEN amount ELSE 0 END), 2)   AS money_caught_pct

FROM rule_flags
GROUP BY rule_name
ORDER BY rule_name;