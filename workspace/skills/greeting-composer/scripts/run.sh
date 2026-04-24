#!/usr/bin/env bash
# Auto-generated script for greeting-composer
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="greeting-composer"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${ORG_ID:?ERROR: ORG_ID not set}"
: "${AGENT_ID:?ERROR: AGENT_ID not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/weather-fetcher_${RUN_ID}.json"
OUTPUT_FILE="/tmp/greeting-composer_${RUN_ID}.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
# Body pre-authored by the Scripter agent. See .pipeline/skill-logic.json.
# Read upstream weather JSON, compose a warm morning greeting, write output
python3 - "$INPUT_FILE" "$OUTPUT_FILE" <<'PY'
import json, sys, datetime

inp, out = sys.argv[1], sys.argv[2]

with open(inp) as f:
    weather = json.load(f)

# Extract weather fields from the upstream weather-fetcher output
temperature_c = weather.get("temperature_c", None)
conditions = weather.get("conditions", "")
location = weather.get("location", "Mumbai")
date_key = weather.get("date_key", datetime.date.today().isoformat())

# Build a warm, friendly greeting incorporating temperature and conditions
if temperature_c is not None:
    temp_str = f"{temperature_c:.1f}°C"
else:
    temp_str = "an unknown temperature"

if conditions:
    conditions_lower = conditions.lower()
else:
    conditions_lower = ""

# Pick an appropriate emoji for the conditions
if any(w in conditions_lower for w in ["sun", "clear", "fair"]):
    emoji = "☀️"
elif any(w in conditions_lower for w in ["partly", "mostly"]):
    emoji = "🌤️"
elif any(w in conditions_lower for w in ["cloud", "overcast"]):
    emoji = "☁️"
elif any(w in conditions_lower for w in ["rain", "drizzle", "shower"]):
    emoji = "🌧️"
elif any(w in conditions_lower for w in ["thunder", "storm"]):
    emoji = "⚡"
elif any(w in conditions_lower for w in ["fog", "mist", "haze"]):
    emoji = "🌫️"
elif any(w in conditions_lower for w in ["snow"]):
    emoji = "❄️"
else:
    emoji = "🌍"

# Compose the greeting
greeting_lines = [
    f"{emoji} Good morning! 🌅",
    f"",
    f"Here's your weather update for {location} today ({date_key}):",
    f"🌡️ Temperature: {temp_str}",
    f"🌤️ Conditions: {conditions if conditions else 'Unknown'}",
    f"",
    f"Have a wonderful day ahead! 🌟"
]

greeting = "\n".join(greeting_lines)

result = {
    "greeting": greeting,
    "temperature_c": temperature_c,
    "conditions": conditions,
    "date_key": date_key,
    "location": location
}

with open(out, "w") as f:
    json.dump(result, f, ensure_ascii=False, indent=2)

print(f"Composed morning greeting for {location} on {date_key}: {temp_str}, {conditions}")
PY

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: greeting-composer complete"
