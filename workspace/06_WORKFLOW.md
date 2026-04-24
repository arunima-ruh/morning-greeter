# Workflow — End-to-End Process Flow

## Complete Workflow

```
┌──────────────────────────────────────────────────────────────────────────┐
│                                                                          │
│   PHASE 1: TRIGGER                                                       │
│                                                                          │
│   Cron fires at 30 1 * * * (7:00 AM IST)       ← [T2: Scheduled]       │
│           ↓                                                              │
│   Generate RUN_ID for this execution                ← [Auto]            │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 2: WEATHER FETCH                                                 │
│                                                                          │
│   WebFetch https://wttr.in/Mumbai?format=j1         ← [Auto]            │
│           ↓                                                              │
│   Extract temp_C and weatherDesc from JSON          ← [Auto]            │
│           ↓                                                              │
│   Write /tmp/weather-fetcher_${RUN_ID}.json         ← [Auto]            │
│           ↓                                                              │
│   If fetch fails → log error, record delivered:false, exit               │
│   If fetch OK   → continue to Phase 3                                   │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 3: GREETING COMPOSE                                              │
│                                                                          │
│   Read /tmp/weather-fetcher_${RUN_ID}.json          ← [Auto]            │
│           ↓                                                              │
│   Select emoji based on conditions                  ← [Auto]            │
│           ↓                                                              │
│   Compose greeting (location, date, temp, emoji)    ← [Auto]            │
│           ↓                                                              │
│   Write /tmp/greeting-composer_${RUN_ID}.json       ← [Auto]            │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 4: TELEGRAM DELIVERY                                             │
│                                                                          │
│   Read /tmp/greeting-composer_${RUN_ID}.json        ← [Auto]            │
│           ↓                                                              │
│   message() → send to TELEGRAM_CHAT_ID              ← [Auto]            │
│           ↓                                                              │
│   If delivery fails → record delivered:false                             │
│   If delivery OK   → record delivered:true                               │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 5: DATABASE WRITE                                                │
│                                                                          │
│   data_writer.py write → result_weather_deliveries  ← [Auto]            │
│           ↓                                                              │
│   Upsert on date_key (idempotent if run twice)      ← [Auto]            │
│           ↓                                                              │
│   Run complete ✅                                                        │
│                                                                          │
└──────────────────────────────────────────────────────────────────────────┘
```

## Exception Handling

| Exception                         | Agent Action                                          | Escalation                        |
|-----------------------------------|-------------------------------------------------------|-----------------------------------|
| wttr.in unreachable / timeout     | Skip Telegram send; write `delivered: false` to DB    | Retry on next cron cycle (next day) |
| Weather JSON missing expected fields | Use fallback text ("weather unavailable"); still send | Log parse error to stdout          |
| Telegram send failure             | Write `delivered: false` to DB; log error             | Retry on next cron cycle (next day) |
| Database write failure            | Log error to stdout; do not retry automatically       | Manual inspection via query tool   |
| Missing TELEGRAM_CHAT_ID env var  | Abort with clear error message before any API calls   | Operator must set env var          |
| Missing PG_CONNECTION_STRING      | Skip DB write (optional); log warning                 | Operator must set env var          |
