# Step 2 of 5 — Rules

## Custom Agent Rules

| #    | Rule                                                                                          | Category          |
|------|-----------------------------------------------------------------------------------------------|-------------------|
| R1   | Always fetch fresh weather data on each run — do not re-use cached values from previous runs  | Data Quality      |
| R2   | Always include the date, temperature, and conditions in every greeting message                 | Output Quality    |
| R3   | If weather fetch fails, skip the Telegram send and record `delivered: false` in the database  | Error Handling    |
| R4   | Never send duplicate greetings for the same `date_key` — upsert ensures idempotency           | Data Integrity    |
| R5   | Use the configured `TELEGRAM_CHAT_ID` only — never send to arbitrary chat IDs                 | Security          |
| R6   | Do not expose raw weather API responses or internal file paths in Telegram messages            | Security          |

## Inherited Org Soul Rules (Cannot Be Removed)

| #    | Rule                                                                              | Source    |
|------|-----------------------------------------------------------------------------------|-----------|
| OS1  | Never run destructive database operations (DROP, DELETE, TRUNCATE, ALTER)         | Org Admin |
| OS2  | All database writes must go through `scripts/data_writer.py` — no raw SQL        | Org Admin |
| OS3  | Every write operation must include a `run_id` for full audit trail                | Org Admin |
| OS4  | Never store credentials, API keys, or tokens in generated output files            | Org Admin |
| OS5  | Agent must operate within its defined schema only — no cross-schema access        | Org Admin |

## Rule Enforcement Summary

| Metric                  | Value  |
|-------------------------|--------|
| Total Custom Rules      | 6      |
| Total Inherited Rules   | 5      |
| **Total Active Rules**  | **11** |
| Max Allowed             | 20     |
| Remaining Slots         | 9      |

## Rule Categories Breakdown

| Category          | Count | Rule IDs           |
|-------------------|-------|--------------------|
| Data Quality      | 1     | R1                 |
| Output Quality    | 1     | R2                 |
| Error Handling    | 1     | R3                 |
| Data Integrity    | 1     | R4                 |
| Security          | 2     | R5, R6             |
| Database Safety   | 3     | OS1, OS2, OS3      |
| Credentials       | 1     | OS4                |
| Access Control    | 1     | OS5                |
