# Step 4 of 5 — Triggers

## Active Triggers

### T1 — On User Message (Always On)

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | Conversational                     |
| **Status**  | ✅ Always On                       |
| **Channel** | Telegram, Web Chat                 |

**Sample User Queries This Trigger Handles:**

- "Did you send my greeting today?"
- "What was the weather in Mumbai this morning?"
- "Show me the last 7 days of deliveries"
- "Was today's message delivered successfully?"
- "What's the weather like right now?"

---

### T2 — Scheduled: Daily Morning Greeting

| Field           | Value                              |
|-----------------|------------------------------------|
| **Type**        | Scheduled                          |
| **Status**      | ✅ Active                          |
| **Frequency**   | Daily                              |
| **Time**        | 7:00 AM IST (Asia/Kolkata)         |
| **Cron**        | `30 1 * * *`                       |

**What It Does:**

- Triggers the main workflow: weather fetch → greeting compose → Telegram send
- Records the delivery result (temperature, conditions, message, delivered status) in PostgreSQL
- Idempotent — if run twice on the same day, the database upsert prevents duplicates

---

## Trigger Summary

| Trigger ID | Type       | Frequency             | Status |
|------------|------------|-----------------------|--------|
| T1         | User Msg   | Always on             | ✅     |
| T2         | Scheduled  | Daily at 7:00 AM IST  | ✅     |
