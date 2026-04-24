---
name: greeting-composer
version: 1.0.0
description: "Composes a warm, friendly morning greeting message incorporating the weather data"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID, RUN_ID]
    primaryEnv: PG_CONNECTION_STRING
---

# Greeting Composer

## I/O Contract

- **Input:** `/tmp/weather-fetcher_${RUN_ID}.json`
- **Output:** `/tmp/greeting-composer_${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
