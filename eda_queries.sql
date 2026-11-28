{\rtf1\ansi\ansicpg1252\cocoartf2908
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fnil\fcharset0 Menlo-Regular;}
{\colortbl;\red255\green255\blue255;\red70\green137\blue204;\red24\green29\blue34;\red193\green193\blue193;
\red194\green126\blue101;\red167\green197\blue152;\red212\green214\blue154;\red89\green138\blue67;\red205\green173\blue106;
}
{\*\expandedcolortbl;;\cssrgb\c33725\c61176\c83922;\cssrgb\c12157\c15294\c17647;\cssrgb\c80000\c80000\c80000;
\cssrgb\c80784\c56863\c47059;\cssrgb\c70980\c80784\c65882;\cssrgb\c86275\c86275\c66667;\cssrgb\c41569\c60000\c33333;\cssrgb\c84314\c72941\c49020;
}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\deftab720
\pard\pardeftab720\partightenfactor0

\f0\fs26 \cf2 \cb3 \expnd0\expndtw0\kerning0
USE\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 ;\cb1 \
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 LIMIT\cf4  \cf6 10\cf4 ;\cb1 \
\
\cf2 \cb3 SELECT\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 FROM\cf4  frauddata;\cb1 \
\
\cf2 \cb3 SELECT DISTINCT\cf4 (step)\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 ORDER BY\cf4  step;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  step, \cf2 type\cf4 , amount, nameOrig, \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 GROUP BY\cf4  step, \cf2 type\cf4 , amount, nameOrig\cb1 \
\cf2 \cb3 HAVING\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 >\cf4  \cf6 1\cf4 \cb1 \
\cf2 \cb3 ORDER BY\cf4  step, \cf2 type\cf4 , amount, nameOrig;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  \cf7 count\cf4 (\cf6 *\cf4 ) \cf2 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 WHERE\cf4  isFlaggedFraud \cf6 =\cf4  \cf6 1\cf4  \cf2 AND\cf4  amount \cf6 >\cf4  \cf6 200000\cf4 ;\cb1 \
\
\cf2 \cb3 SELECT\cf4  \cf7 count\cf4 (\cf6 *\cf4 ) \cf2 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 WHERE\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 "TRANSFER"\cf4  \cf2 and\cf4  amount \cf6 >\cf4  \cf6 200000\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (step)           \cf2 AS\cf4  step_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (\cf2 type\cf4 )           \cf2 AS\cf4  type_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (amount)         \cf2 AS\cf4  amount_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (nameOrig)       \cf2 AS\cf4  nameOrig_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (oldbalanceOrg)  \cf2 AS\cf4  oldbalanceOrg_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (newbalanceOrig) \cf2 AS\cf4  newbalanceOrig_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (nameDest)       \cf2 AS\cf4  nameDest_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (oldbalanceDest) \cf2 AS\cf4  oldbalanceDest_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (newbalanceDest) \cf2 AS\cf4  newbalanceDest_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (isFraud)        \cf2 AS\cf4  isFraud_nulls,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 -\cf4  \cf7 COUNT\cf4 (isFlaggedFraud) \cf2 AS\cf4  isFlaggedFraud_nulls\cb1 \
\cf2 \cb3 FROM\cf4  frauddata;\cb1 \
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4 \cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 WHERE\cf4  amount \cf6 <=\cf4  \cf6 0\cf4 ;\cb1 \
\
\
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 MIN\cf4 (txn_count)            \cf2 AS\cf4  min_per_hour,\cb1 \
\cb3   \cf7 MAX\cf4 (txn_count)            \cf2 AS\cf4  max_per_hour,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf7 AVG\cf4 (txn_count), \cf6 0\cf4 )  \cf2 AS\cf4  avg_per_hour,\cb1 \
\cb3   PERCENTILE(txn_count, \cf6 0\cf4 .\cf6 5\cf4 ) \cf2 AS\cf4  median_per_hour\cb1 \
\cf2 \cb3 FROM\cf4  (\cb1 \
\cb3   \cf2 SELECT\cf4  step, \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  txn_count\cb1 \
\cb3   \cf2 FROM\cf4  frauddata\cb1 \
\cb3   \cf2 GROUP BY\cf4  step\cb1 \
\cb3 );\cb1 \
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   CEIL(step \cf6 /\cf4  \cf6 24\cf4 )  \cf2 AS\cf4  \cf2 day\cf4 ,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )         \cf2 AS\cf4  txn_count,\cb1 \
\cb3   \cf7 MIN\cf4 (step)        \cf2 AS\cf4  first_step,\cb1 \
\cb3   \cf7 MAX\cf4 (step)        \cf2 AS\cf4  last_step\cb1 \
\cf2 \cb3 FROM\cf4  (\cf2 SELECT\cf4  step, \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  txn_count\cb1 \
\cb3   \cf2 FROM\cf4  frauddata\cb1 \
\cb3   \cf2 GROUP BY\cf4  step)\cb1 \
\cf2 \cb3 GROUP BY\cf4  CEIL(step \cf6 /\cf4  \cf6 24\cf4 )\cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf2 day\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  \cf7 SUM\cf4 (sender_math_broken)\cf6 /\cf7 SUM\cf4 (total) \cf6 *\cf4  \cf6 100\cf4  \cf2 FROM\cf4  (\cf2 SELECT\cf4 \cb1 \
\cb3   \cf2 type\cf4 ,\cb1 \
\cb3   isFraud,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  total,\cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf7 ABS\cf4 (\cb1 \
\cb3         newbalanceOrig \cf6 -\cf4 \cb1 \
\cb3         \cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'CASH_IN'\cf4  \cf2 THEN\cf4  oldbalanceOrg \cf6 +\cf4  amount\cb1 \
\cb3              \cf2 ELSE\cf4  oldbalanceOrg \cf6 -\cf4  amount \cf2 END\cf4 \cb1 \
\cb3       ) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  sender_math_ok,\cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf7 ABS\cf4 (\cb1 \
\cb3         newbalanceOrig \cf6 -\cf4 \cb1 \
\cb3         \cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'CASH_IN'\cf4  \cf2 THEN\cf4  oldbalanceOrg \cf6 +\cf4  amount\cb1 \
\cb3              \cf2 ELSE\cf4  oldbalanceOrg \cf6 -\cf4  amount \cf2 END\cf4 \cb1 \
\cb3       ) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  sender_math_broken\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf2 type\cf4 , isFraud\cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf2 type\cf4 , isFraud);\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4  \cf7 SUM\cf4 (receiver_math_broken)\cf6 /\cf7 SUM\cf4 (total) \cf6 *\cf4  \cf6 100\cf4  \cf2 FROM\cf4  (\cf2 SELECT\cf4 \cb1 \
\cb3   \cf2 type\cf4 ,\cb1 \
\cb3   \cf7 LEFT\cf4 (nameDest, \cf6 1\cf4 ) \cf2 AS\cf4  dest_kind,\cb1 \
\cb3   isFraud,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  total,\cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf7 ABS\cf4 (\cb1 \
\cb3         newbalanceDest \cf6 -\cf4 \cb1 \
\cb3         \cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'CASH_IN'\cf4  \cf2 THEN\cf4  oldbalanceDest \cf6 -\cf4  amount\cb1 \
\cb3              \cf2 ELSE\cf4  oldbalanceDest \cf6 +\cf4  amount \cf2 END\cf4 \cb1 \
\cb3       ) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  receiver_math_ok,\cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf7 ABS\cf4 (\cb1 \
\cb3         newbalanceDest \cf6 -\cf4 \cb1 \
\cb3         \cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'CASH_IN'\cf4  \cf2 THEN\cf4  oldbalanceDest \cf6 -\cf4  amount\cb1 \
\cb3              \cf2 ELSE\cf4  oldbalanceDest \cf6 +\cf4  amount \cf2 END\cf4 \cb1 \
\cb3       ) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  receiver_math_broken\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf2 type\cf4 , \cf7 LEFT\cf4 (nameDest, \cf6 1\cf4 ), isFraud\cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf2 type\cf4 , dest_kind, isFraud);\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  (\cf2 SELECT\cf4  (\cf2 SELECT\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 FROM\cf4  frauddata) \cf6 -\cf4  (\cf2 SELECT\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 WHERE\cf4  (amount \cf6 >\cf4  oldbalanceOrg)\cb1 \
\cf2 \cb3 AND\cf4  (oldbalanceDest \cf6 <>\cf4  newbalanceDest)))\cf6 /\cf4 (\cf2 SELECT\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 FROM\cf4  frauddata) \cf6 *\cf4  \cf6 100\cf4 ;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  total,\cb1 \
\
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceOrg \cf6 -\cf4  newbalanceOrig) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf6 /\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ), \cf6 2\cf4 ) \cf2 AS\cf4  pct_failed,\cb1 \
\
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceOrg \cf6 -\cf4  newbalanceOrig) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf6 /\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ), \cf6 2\cf4 ) \cf2 AS\cf4  pct_receiver_quirk,\cb1 \
\
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf6 /\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ), \cf6 2\cf4 ) \cf2 AS\cf4  pct_dq_overspend\cb1 \
\
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 WHERE\cf4  \cf2 type\cf4  \cf6 <>\cf4  \cf5 'CASH_IN'\cf4 ;\cb1 \
\
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf2 type\cf4 ,\cb1 \
\cb3   isFraud,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  total,\cb1 \
\
\cb3   \cf8 -- all rows where amount > sender's balance\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  exceeds,\cb1 \
\
\cb3   \cf8 -- 1. failed candidates: neither balance changed\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceOrg \cf6 -\cf4  newbalanceOrig) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  failed_candidates,\cb1 \
\
\cb3   \cf8 -- 2. balance quirk: sender changed, receiver didn't\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceOrg \cf6 -\cf4  newbalanceOrig) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  receiver_quirk,\cb1 \
\
\cb3   \cf8 -- 3. data quality issue: money reached receiver despite insufficient funds\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  dq_overspend,\cb1 \
\
\cb3   \cf8 -- percentages of all transactions of that type\cf4 \cb1 \
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceOrg \cf6 -\cf4  newbalanceOrig) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf6 /\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ), \cf6 2\cf4 ) \cf2 AS\cf4  pct_failed,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceOrg \cf6 -\cf4  newbalanceOrig) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf6 /\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ), \cf6 2\cf4 ) \cf2 AS\cf4  pct_quirk,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  amount \cf6 >\cf4  oldbalanceOrg\cb1 \
\cb3             \cf2 AND\cf4  \cf7 ABS\cf4 (oldbalanceDest \cf6 -\cf4  newbalanceDest) \cf6 >=\cf4  \cf6 0\cf4 .\cf6 01\cf4 \cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf6 /\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ), \cf6 2\cf4 ) \cf2 AS\cf4  pct_dq_overspend\cb1 \
\
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 WHERE\cf4  \cf2 type\cf4  \cf6 <>\cf4  \cf5 'CASH_IN'\cf4 \cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf2 type\cf4 , isFraud\cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf2 type\cf4 , isFraud;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 ROUND\cf4 (\cf7 AVG\cf4 (amount), \cf6 2\cf4 )       \cf2 AS\cf4  mean,\cb1 \
\cb3   PERCENTILE(amount, \cf6 0\cf4 .\cf6 25\cf4 )    \cf2 AS\cf4  p25,\cb1 \
\cb3   PERCENTILE(amount, \cf6 0\cf4 .\cf6 50\cf4 )    \cf2 AS\cf4  median,\cb1 \
\cb3   PERCENTILE(amount, \cf6 0\cf4 .\cf6 75\cf4 )    \cf2 AS\cf4  p75,\cb1 \
\cb3   PERCENTILE(amount, \cf6 0\cf4 .\cf6 90\cf4 )    \cf2 AS\cf4  p90,\cb1 \
\cb3   PERCENTILE(amount, \cf6 0\cf4 .\cf6 99\cf4 )    \cf2 AS\cf4  p99,\cb1 \
\cb3   \cf7 MAX\cf4 (amount)                 \cf2 AS\cf4  \cf2 max\cf4 \cb1 \
\cf2 \cb3 FROM\cf4  frauddata;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf2 CASE\cf4 \cb1 \
\cb3     \cf2 WHEN\cf4  amount \cf6 <\cf4  \cf6 10000\cf4     \cf2 THEN\cf4  \cf5 '1. <10k'\cf4 \cb1 \
\cb3     \cf2 WHEN\cf4  amount \cf6 <\cf4  \cf6 50000\cf4     \cf2 THEN\cf4  \cf5 '2. 10k-50k'\cf4 \cb1 \
\cb3     \cf2 WHEN\cf4  amount \cf6 <\cf4  \cf6 100000\cf4    \cf2 THEN\cf4  \cf5 '3. 50k-100k'\cf4 \cb1 \
\cb3     \cf2 WHEN\cf4  amount \cf6 <\cf4  \cf6 200000\cf4    \cf2 THEN\cf4  \cf5 '4. 100k-200k'\cf4 \cb1 \
\cb3     \cf2 WHEN\cf4  amount \cf6 <\cf4  \cf6 1000000\cf4   \cf2 THEN\cf4  \cf5 '5. 200k-1M'\cf4 \cb1 \
\cb3     \cf2 ELSE\cf4                         \cf5 '6. 1M+'\cf4 \cb1 \
\cb3   \cf2 END\cf4  \cf2 AS\cf4  amount_band,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  txn_count,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf6 /\cf4  \cf7 SUM\cf4 (\cf7 COUNT\cf4 (\cf6 *\cf4 )) \cf2 OVER\cf4  (), \cf6 2\cf4 ) \cf2 AS\cf4  pct_of_txns,\cb1 \
\cb3   \cf7 SUM\cf4 (isFraud) \cf2 AS\cf4  fraud_count\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf6 1\cf4 \cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf6 1\cf4 ;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )                                                     \cf2 AS\cf4  fraud_rows,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf7 SUM\cf4 (amount), \cf6 2\cf4 )                                        \cf2 AS\cf4  fraud_amount_all_rows,\cb1 \
\
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'TRANSFER'\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )           \cf2 AS\cf4  fraud_transfers,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'TRANSFER'\cf4  \cf2 THEN\cf4  amount \cf2 END\cf4 ), \cf6 2\cf4 )   \cf2 AS\cf4  fraud_amount_transfers,\cb1 \
\
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'CASH_OUT'\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )           \cf2 AS\cf4  fraud_cashouts,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'CASH_OUT'\cf4  \cf2 THEN\cf4  amount \cf2 END\cf4 ), \cf6 2\cf4 )   \cf2 AS\cf4  fraud_amount_cashouts,\cb1 \
\
\cb3   \cf7 ROUND\cf4 (\cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'TRANSFER'\cf4  \cf2 THEN\cf4  amount \cf2 END\cf4 )\cb1 \
\cb3         \cf6 /\cf4  \cf7 SUM\cf4 (amount), \cf6 4\cf4 )                                      \cf2 AS\cf4  transfer_share_of_total\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 WHERE\cf4  isFraud \cf6 =\cf4  \cf6 1\cf4 ;\cb1 \
\
\
\
\
\cf2 \cb3 SELECT\cf4  \cb1 \
\cb3   \cf2 CASE\cf4  \cf2 WHEN\cf4  nameDest \cf2 LIKE\cf4  \cf5 'C%'\cf4  \cf2 THEN\cf4  \cf5 'C'\cf4  \cf2 ELSE\cf4  \cf5 'M'\cf4  \cf2 END\cf4  \cf2 AS\cf4  dest_kind,\cb1 \
\cb3   \cf2 type\cf4 ,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf2 CASE\cf4  \cf2 WHEN\cf4  nameDest \cf2 LIKE\cf4  \cf5 'C%'\cf4  \cf2 THEN\cf4  \cf5 'C'\cf4  \cf2 ELSE\cf4  \cf5 'M'\cf4  \cf2 END\cf4 , \cf2 type\cf4 ;\cb1 \
\
\
\
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4 , \cf9 T1\cf4 .\cf9 count\cf4  \cf6 =\cf4  \cf9 T2\cf4 .\cf9 rows_in_table\cf4   \cf2 AS\cf4  is_match \cf2 FROM\cf4 \cb1 \
\cb3 (\cf2 SELECT\cf4  CEIL(step\cf6 /24\cf4 ) \cf2 as\cf4  \cf2 day\cf4 ,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 as\cf4  count\cb1 \
\cf2 \cb3 FROM\cf4  read_files(\cb1 \
\cb3   \cf5 '/Volumes/my-projects/fraud-analysis/raw_files/landing/day_0*'\cf4 ,\cb1 \
\cb3   \cf2 format\cf4  \cf6 =>\cf4  \cf5 'csv'\cf4 ,\cb1 \
\cb3   header \cf6 =>\cf4  \cf2 true\cf4 \cb1 \
\cb3 )\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf6 1\cf4 ) \cf2 as\cf4  T1\cb1 \
\cf2 \cb3 FULL OUTER JOIN\cf4  (\cb1 \
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   CEIL(step \cf6 /\cf4  \cf6 24\cf4 ) \cf2 AS\cf4  \cf2 day\cf4 ,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )        \cf2 AS\cf4  rows_in_table\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .frauddata\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf6 1\cf4 \cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf6 1\cf4 ) \cf2 as\cf4  T2\cb1 \
\cf2 \cb3 ON\cf4  \cf9 T1\cf4 .\cf9 day\cf4  \cf6 =\cf4  \cf9 T2\cf4 .\cf9 day\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  \cb1 \
\cb3   \cf6 *\cf4 ,\cb1 \
\cb3   \cf9 T1\cf4 .\cf9 count\cf4  \cf6 =\cf4  \cf9 T2\cf4 .\cf9 count\cf4  \cf2 as\cf4  is_match\cb1 \
\cf2 \cb3 FROM\cf4 (\cb1 \
\cf2 \cb3 SELECT\cf4  \cb1 \
\cb3   CEIL(step\cf6 /24\cf4 ) \cf2 as\cf4  \cf2 day\cf4 ,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 as\cf4  count\cb1 \
\cf2 \cb3 FROM\cf4  bronze_transactions \cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf6 1\cf4 \cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf6 1\cf4 ) \cf2 as\cf4  T1\cb1 \
\cf2 \cb3 FULL OUTER JOIN\cf4 \cb1 \
\cb3 (\cf2 SELECT\cf4  \cb1 \
\cb3   CEIL(step\cf6 /24\cf4 ) \cf2 as\cf4  \cf2 day\cf4 ,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 as\cf4  count\cb1 \
\cf2 \cb3 FROM\cf4  frauddata\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf6 1\cf4 \cb1 \
\cf2 \cb3 ORDER BY\cf4  \cf6 1\cf4 ) \cf2 as\cf4  T2\cb1 \
\cf2 \cb3 ON\cf4  \cf9 T1\cf4 .\cf9 day\cf4  \cf6 =\cf4  \cf9 T2\cf4 .\cf9 day\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )                      \cf2 AS\cf4  total_rows,\cb1 \
\cb3   \cf7 COUNT\cf4 (\cf2 DISTINCT\cf4  source_file)   \cf2 AS\cf4  files_loaded,\cb1 \
\cb3   \cf7 MIN\cf4 (step)                     \cf2 AS\cf4  min_step,\cb1 \
\cb3   \cf7 MAX\cf4 (step)                     \cf2 AS\cf4  max_step\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .bronze_transactions;\cb1 \
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 from\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .bronze_transactions \cf2 LIMIT\cf4  \cf6 10\cf4 ;\cb1 \
\
\
\cf2 \cb3 DESCRIBE\cf4  \cf2 TABLE\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .bronze_transactions;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  \cf7 COUNT\cf4 (\cf6 *\cf4 )\cb1 \
\cf2 \cb3 FROM\cf4  bronze_transactions\cb1 \
\cf2 \cb3 WHERE\cf4  \cf5 `_rescued_data`\cf4  \cf2 IS NOT NULL\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 FROM\cf4  silver_transactions \cf2 LIMIT\cf4  \cf6 10\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 NOT\cf4  (amount \cf6 >=\cf4  \cf6 0\cf4 ) \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )                       \cf2 AS\cf4  fail_valid_amount,\cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  \cf2 type\cf4  \cf2 NOT\cf4  \cf2 IN\cf4  (\cf5 'CASH_IN'\cf4 ,\cf5 'CASH_OUT'\cf4 ,\cf5 'DEBIT'\cf4 ,\cf5 'PAYMENT'\cf4 ,\cf5 'TRANSFER'\cf4 )\cb1 \
\cb3            \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )                                              \cf2 AS\cf4  fail_valid_type,\cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  is_fraud \cf2 NOT\cf4  \cf2 IN\cf4  (\cf6 0\cf4 , \cf6 1\cf4 ) \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )                  \cf2 AS\cf4  fail_valid_fraud_label,\cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  step \cf2 NOT\cf4  \cf2 BETWEEN\cf4  \cf6 1\cf4  \cf2 AND\cf4  \cf6 743\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )              \cf2 AS\cf4  fail_valid_step\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .silver_transactions;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )                      \cf2 AS\cf4  total_rows,         \cf8 -- expect 6,362,620\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (is_fraud)                 \cf2 AS\cf4  fraud_rows,         \cf8 -- expect 8,213\cf4 \cb1 \
\cb3   \cf7 MIN\cf4 (\cf2 day\cf4 ), \cf7 MAX\cf4 (\cf2 day\cf4 ),                                  \cf8 -- expect 1 and 31\cf4 \cb1 \
\cb3   \cf7 MIN\cf4 (hour_of_day), \cf7 MAX\cf4 (hour_of_day),                  \cf8 -- expect 0 and 23\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf2 DISTINCT\cf4  amount_band)   \cf2 AS\cf4  bands,              \cf8 -- expect 6\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf2 DISTINCT\cf4  source_file)   \cf2 AS\cf4  \cf2 files\cf4                \cf8 -- expect 31\cf4 \cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .silver_transactions;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  is_zero_amount \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )                \cf2 AS\cf4  zero_amount,          \cf8 -- expect 16\cf4 \cb1 \
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 AVG\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  sender_balance_mismatch   \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ), \cf6 1\cf4 ) \cf2 AS\cf4  pct_sender_mismatch,   \cf8 -- expect ~60\cf4 \cb1 \
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 AVG\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  receiver_balance_mismatch \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ), \cf6 1\cf4 ) \cf2 AS\cf4  pct_receiver_mismatch, \cf8 -- expect ~52\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  is_overspend \cf2 AND\cf4  is_fraud \cf6 =\cf4  \cf6 1\cf4  \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 ) \cf2 AS\cf4  overspend_fraud,      \cf8 -- expect 29\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (\cf2 CASE\cf4  \cf2 WHEN\cf4  receiver_balance_not_updated \cf2 THEN\cf4  \cf6 1\cf4  \cf2 ELSE\cf4  \cf6 0\cf4  \cf2 END\cf4 )  \cf2 AS\cf4  receiver_not_updated  \cf8 -- new number\cf4 \cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .silver_transactions;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4  \cf2 type\cf4 , \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  rows_not_updated\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .silver_transactions\cb1 \
\cf2 \cb3 WHERE\cf4  receiver_balance_not_updated\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf2 type\cf4 \cb1 \
\cf2 \cb3 ORDER BY\cf4  rows_not_updated \cf2 DESC\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  is_fraud, \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  \cf2 rows\cf4 \cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .silver_transactions\cb1 \
\cf2 \cb3 WHERE\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'TRANSFER'\cf4  \cf2 AND\cf4  counterparty_balance_not_updated\cb1 \
\cf2 \cb3 GROUP BY\cf4  is_fraud;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 FROM\cf4  daily_fraud_kpis;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 COUNT\cf4 (\cf6 *\cf4 )                \cf2 AS\cf4  \cf2 days\cf4 ,          \cf8 -- expect 31\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (total_transactions) \cf2 AS\cf4  \cf2 transactions\cf4 ,  \cf8 -- expect 6,362,620\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (fraud_thefts)       \cf2 AS\cf4  thefts,        \cf8 -- expect 4,097\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (gross_fraud_loss)   \cf2 AS\cf4  loss           \cf8 -- expect ~6,067,213,184\cf4 \cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .daily_fraud_kpis;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (total_transactions)  \cf2 AS\cf4  \cf2 transactions\cf4 ,        \cf8 -- expect 6,362,620\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (fraud_transactions)  \cf2 AS\cf4  fraud_rows,          \cf8 -- expect 8,213\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (fraud_cases)         \cf2 AS\cf4  cases,               \cf8 -- expect 4,097\cf4 \cb1 \
\cb3   \cf7 SUM\cf4 (fraud_loss)          \cf2 AS\cf4  loss                 \cf8 -- expect ~6,067,213,184\cf4 \cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .fraud_by_segment;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  \cf2 type\cf4 , \cf7 SUM\cf4 (fraud_transactions) \cf2 AS\cf4  fraud_rows\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .fraud_by_segment\cb1 \
\cf2 \cb3 GROUP BY\cf4  \cf2 type\cf4 \cb1 \
\cf2 \cb3 ORDER BY\cf4  fraud_rows \cf2 DESC\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   customer_account_emptied,\cb1 \
\cb3   \cf7 SUM\cf4 (total_transactions)  \cf2 AS\cf4  \cf2 transactions\cf4 ,\cb1 \
\cb3   \cf7 SUM\cf4 (fraud_cases)         \cf2 AS\cf4  fraud_cases,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf6 100\cf4 .\cf6 0\cf4  \cf6 *\cf4  \cf7 SUM\cf4 (fraud_cases) \cf6 /\cf4  \cf7 SUM\cf4 (total_transactions), \cf6 3\cf4 ) \cf2 AS\cf4  fraud_rate_pct\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .fraud_by_segment\cb1 \
\cf2 \cb3 WHERE\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'TRANSFER'\cf4 \cb1 \
\cf2 \cb3 GROUP BY\cf4  customer_account_emptied;\cb1 \
\
\
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 FROM\cf4  rule_evaluation;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  amount, \cf7 COUNT\cf4 (\cf6 *\cf4 ) \cf2 AS\cf4  cases\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .silver_transactions\cb1 \
\cf2 \cb3 WHERE\cf4  \cf2 type\cf4  \cf6 =\cf4  \cf5 'TRANSFER'\cf4  \cf2 AND\cf4  is_fraud \cf6 =\cf4  \cf6 1\cf4 \cb1 \
\cb3   \cf2 AND\cf4  \cf2 NOT\cf4  (customer_old_balance \cf6 >\cf4  \cf6 0\cf4  \cf2 AND\cf4  customer_new_balance \cf6 <\cf4  \cf6 0\cf4 .\cf6 01\cf4 )\cb1 \
\cf2 \cb3 GROUP BY\cf4  amount\cb1 \
\cf2 \cb3 ORDER BY\cf4  cases \cf2 DESC\cf4 \cb1 \
\cf2 \cb3 LIMIT\cf4  \cf6 10\cf4 ;\cb1 \
\
\
\cf2 \cb3 WITH\cf4  current_rule \cf2 AS\cf4  (\cb1 \
\cb3   \cf2 SELECT\cf4  net_fraud_loss \cf2 AS\cf4  current_net_loss\cb1 \
\cb3   \cf2 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .rule_evaluation\cb1 \
\cb3   \cf2 WHERE\cf4  rule_name \cf2 LIKE\cf4  \cf5 'A.%'\cf4 \cb1 \
\cb3 )\cb1 \
\cf2 \cb3 SELECT\cf4 \cb1 \
\cb3   \cf9 r\cf4 .\cf9 rule_name\cf4 ,\cb1 \
\cb3   \cf9 r\cf4 .\cf9 net_fraud_loss\cf4 ,\cb1 \
\cb3   \cf9 c\cf4 .\cf9 current_net_loss\cf4  \cf6 -\cf4  \cf9 r\cf4 .\cf9 net_fraud_loss\cf4                           \cf2 AS\cf4  savings_31_days,\cb1 \
\cb3   \cf7 ROUND\cf4 ((\cf9 c\cf4 .\cf9 current_net_loss\cf4  \cf6 -\cf4  \cf9 r\cf4 .\cf9 net_fraud_loss\cf4 ) \cf6 *\cf4  \cf6 365\cf4  \cf6 /\cf4  \cf6 31\cf4 , \cf6 0\cf4 )   \cf2 AS\cf4  est_annual_savings,\cb1 \
\cb3   \cf9 r\cf4 .\cf9 honest_flagged\cf4 ,\cb1 \
\cb3   \cf7 ROUND\cf4 (\cf9 r\cf4 .\cf9 honest_flagged\cf4  \cf6 *\cf4  \cf6 365\cf4  \cf6 /\cf4  \cf6 31\cf4 , \cf6 0\cf4 )                          \cf2 AS\cf4  est_annual_honest_flags\cb1 \
\cf2 \cb3 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .rule_evaluation r\cb1 \
\cf2 \cb3 CROSS JOIN\cf4  current_rule c\cb1 \
\cf2 \cb3 ORDER BY\cf4  est_annual_savings \cf2 DESC\cf4 ;\cb1 \
\
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .daily_fraud_kpis \cf2 ORDER BY\cf4  \cf2 day\cf4 ;\cb1 \
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .fraud_by_segment;\cb1 \
\
\cf2 \cb3 SELECT\cf4  \cf6 *\cf4  \cf2 FROM\cf4  \cf5 `my-projects`\cf4 .\cf5 `fraud-analysis`\cf4 .rule_evaluation \cf2 ORDER BY\cf4  rule_name;\cb1 \
}