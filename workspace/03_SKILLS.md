# Step 3 of 5 — Skills

## Plain English Description (Input)

```
Every morning at 7:00 AM IST, fetch the current weather for Mumbai from wttr.in,
compose a warm friendly greeting with the temperature and conditions, and deliver
it to Telegram. Record each delivery in PostgreSQL.
```

## Added Skills

| #    | Skill ID              | Skill Name          | Mode   | Risk Level | Description                                                                 |
|------|-----------------------|---------------------|--------|------------|-----------------------------------------------------------------------------|
| S1   | `data-writer`         | Data Writer         | Auto   | Low        | Handles all PostgreSQL upsert operations for run tracking                   |
| S2   | `weather-fetcher`     | Weather Fetcher     | Auto   | Low        | Fetches current temperature and conditions for Mumbai via wttr.in (WebFetch) |
| S3   | `greeting-composer`   | Greeting Composer   | Auto   | Low        | Composes a warm, friendly morning greeting incorporating weather data        |
| S4   | `telegram-sender`     | Telegram Sender     | Auto   | Medium     | Sends the composed greeting to Telegram using the native message tool        |

## Execution Mode Summary

| Mode  | Count | Skill IDs                                                          |
|-------|-------|--------------------------------------------------------------------|
| HiTL  | 0     | None                                                               |
| Auto  | 4     | `data-writer`, `weather-fetcher`, `greeting-composer`, `telegram-sender` |

## HiTL Skills — Approval Details

None — all skills run fully automatically. No human approval required.

## Skill Dependencies (Execution Order)

```
data-writer
    ↓
weather-fetcher
    ↓
greeting-composer
    ↓
telegram-sender
```

## Skills Not Found in Library — Custom Built

| Skill ID              | Reason for Custom Build                                              |
|-----------------------|----------------------------------------------------------------------|
| `greeting-composer`   | No existing ClawHub skill for composing personalised weather greetings |

## ClawHub Skills Considered but Not Added

None — all suggestions accepted. Native OpenClaw tools (WebFetch, message) were used where available, eliminating the need for third-party API skills.
