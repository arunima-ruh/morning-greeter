# Step 5 of 5 — Access

## User Access

| Field              | Value                          |
|--------------------|--------------------------------|
| **Access Type**    | Personal / Single-user         |

### Authorized Teams

| Team               | Access Level | Members (approx) |
|--------------------|-------------|-------------------|
| Individual user    | Full        | 1                 |

### Restricted From

| Team / Role             | Reason                                                       |
|-------------------------|--------------------------------------------------------------|
| External users          | Personal agent — not intended for shared or public access    |
| Automated pipelines     | Must not be triggered by external systems without auth        |

---

## HiTL Approvers

None — this agent has no HiTL skills. All actions are fully automated.

### Approval Thresholds

Not applicable — no human approval gates are configured for this agent.

### Approval SLA

Not applicable — no HiTL skills require approval.

---

## Model Configuration

| Field                | Value                                                     |
|----------------------|-----------------------------------------------------------|
| **Primary Model**    | claude-sonnet-4.6 (via OpenRouter)                        |
| **Fallback Model**   | claude-haiku (via OpenRouter)                             |
| **Reason**           | Greeting composition benefits from a natural, warm model  |

### Model Routing

| Task Type                        | Recommended Model       |
|----------------------------------|-------------------------|
| Greeting composition             | claude-sonnet-4.6       |
| Weather data parsing (scripted)  | N/A (shell script)      |
| Telegram delivery (native tool)  | N/A (native tool)       |

---

## Token Budget

| Field                  | Value          |
|------------------------|----------------|
| **Monthly Budget**     | 50,000 tokens  |
| **Alert Threshold**    | 40,000 tokens  |
| **Auto-Pause on Limit**| Yes            |

---

## Security & Permissions

| Permission                                       | Allowed     |
|--------------------------------------------------|-------------|
| Read weather data from wttr.in                   | ✅          |
| Send messages to configured Telegram chat        | ✅          |
| Write to `result_weather_deliveries` table       | ✅          |
| Read from `result_weather_deliveries` table      | ✅          |
| Drop or delete database tables                   | ❌          |
| Access schemas outside agent's own schema        | ❌          |
| Send messages to arbitrary Telegram chat IDs     | ❌          |
