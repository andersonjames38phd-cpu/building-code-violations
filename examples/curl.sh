#!/usr/bin/env bash
# Building Code Violations Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~building-code-violations"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Buildings with roof violations in the last 14 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "keywords": [
      "roof"
    ],
    "inspectedWithinDays": 14,
    "maxResults": 500
  }'

# 2. Immediately hazardous buildings in Brooklyn with a company owner (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "cities": [
      "nyc"
    ],
    "boroughs": [
      "Brooklyn"
    ],
    "severity": "immediate",
    "onlyWithOwnerCompany": true,
    "maxResults": 200
  }'

# 3. Chicago buildings with 5 or more open violations (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "cities": [
      "chicago"
    ],
    "minViolations": 5,
    "maxResults": 200
  }'
