# Building Code Violations Scraper: NYC HPD and Chicago Property Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/building-code-violations)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20building-brightgreen)](#pricing)

**Export buildings with new code violations in New York City and Chicago, with address, every violation, severity, inspection date and correction deadline.** New York rows add the company owner and managing agent from HPD registrations. Filter by keyword, severity, borough or ZIP. No API key.

In the 14 days to 12 December, inspectors recorded open violations at 5,440 New York City building visits and 402 in Chicago. 3,979 of the New York visits found an immediately hazardous violation, and 91% list a company owner or managing agent.

**Try it now →** [apify.com/Turboextract/building-code-violations](https://apify.com/Turboextract/building-code-violations)

---

## Why this exists

- New York records one row per violation, so one bad building fills the list.
- Owners and managing agents sit in a separate registration dataset.
- Chicago and New York use different fields and codes.
- Contractors want the buildings that need their trade, with someone to contact.

---

## Who this is for

- **Roofers, plumbers, electricians and masons** looking for buildings that must make repairs
- **Pest control and mold** companies
- **Violation removal and expediting** firms
- **Property investors** looking for distressed buildings
- **Property managers and lenders** watching a portfolio

---

## What you get

```json
{
  "city": "New York",
  "state": "NY",
  "borough": "Manhattan",
  "neighborhood": "Hamilton Heights-Sugar Hill",
  "address": "610 West 143 Street",
  "zip": "10031",
  "inspectionDate": "2026-12-09",
  "inspectionType": "Housing maintenance",
  "violationCount": 2,
  "highestSeverity": "Immediately hazardous",
  "immediatelyHazardousCount": 1,
  "violations": [
    "§ 27-2005, 27-2007, 27-2041.1 HMC, §238, § 309; § 107 (2) ( C) MDL AND 28 RCNY §25-171: REPLACE OR REPAIR THE SELF-CLOSING DOORS THAT IS MISSING OR DEFECTIVE HINGES AT FIRE DOOR LEADING TO EAST STAIR AT PUBLIC HALL, 6th STORY",
    "§ 27-2005, 2007 ADM CODE REMOVE ALL ENCUMBRANCES CONSISTING OF HOUSEHOLD STORAGE AT EAST STAIR AT PUBLIC HALL, 6th STORY"
  ],
  "violationCodes": [
    "530",
    "538"
  ],
  "status": "Open",
  "correctBy": "2026-12-24",
  "ownerCompany": "PARKSIDE REALTY GROUP LLC",
  "ownerAddress": "250 WEST 57 STREET, SUITE, New York, NY 10107",
  "managingCompany": "A.J. Clarke Real Estate Corp.",
  "managingAddress": "250 WEST 57 STREET, SUITE 720, New York, NY 10107",
  "buildingId": "1062349",
  "parcelId": "1020890041",
  "inspectionId": "41761-2026-12-09",
  "latitude": 40.825309,
  "longitude": -73.951828
}
```

---

## How it works

```mermaid
flowchart LR
    A[Cities, days and filters] --> B[NYC HPD and Chicago violation records] --> C[Grouped by building inspection] --> D[Owner company added in NYC]
```

---

## Quick start

1. Click **Try for free**.
2. Pick **Cities** and set **Inspected within days**, like 14.
3. Add **Violation keywords**, like `roof`, `boiler` or `mold`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~building-code-violations/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"keywords":["roof"],"inspectedWithinDays":14,"maxResults":500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/building-code-violations").call(run_input={"cities":["nyc"],"severity":"immediate","onlyWithOwnerCompany":True})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["address"], row["violationCount"], row["ownerCompany"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `cities` | nyc, chicago | New York City, Chicago or both |
| `inspectedWithinDays` | 14 | Inspected in the last N days |
| `keywords` | – | Words in the violation text |
| `severity` | any | Any, hazardous or immediately hazardous (NYC) |
| `minViolations` | 1 | Skip inspections with fewer violations |
| `openOnly` | true | Open violations only |
| `boroughs` | – | NYC boroughs |
| `zipCodes` | – | NYC ZIP codes |
| `onlyWithOwnerCompany` | false | Skip buildings without a company owner or manager (NYC) |
| `includePaperworkOrders` | false | Also return paperwork orders, like a missing registration (NYC) |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per building delivered.** 1,000 buildings cost $2.

| Option | Cost |
|---|---|
| **Building Code Violations Scraper** | **$2 per 1,000 buildings** |
| Paid violation lead services | $100s per month |
| Searching HPD Online building by building | hours every week |

---

## Common use cases

- **Repair leads** by trade, using keywords
- **Violation alerts** for a portfolio or ZIP
- **Distressed property lists** by number of violations
- **Owner research** across buildings
- **Datasets** on housing conditions for research or AI

---

## Tips for best results

- Keywords match the violation text, so `roof` returns only roof violations at each building.
- One row is one building inspection. Paperwork notices, like a missing registration, are left out by default. `violationCount` counts the violations that match your filters.
- Class C means immediately hazardous, and owners get the shortest deadline to fix it.

---

## Pairs well with

- [Building Permit Leads](https://apify.com/Turboextract/building-permit-leads): permits in six large US cities
- [NYC New Business Licenses](https://apify.com/Turboextract/nyc-new-business-licenses): new licensed businesses in New York
- [Philadelphia Building Permits](https://apify.com/Turboextract/philadelphia-building-permits): permits with contractor and scope

---

## FAQ

**Do I need a key?** No. The actor reads NYC Open Data and the Chicago Data Portal.

**Are tenant names included?** No. Neither city publishes them. Some New York violation texts mention an apartment number.

**Are individual owners included?** No. Only company owners and company managing agents are returned.

**Why is severity empty for Chicago?** Chicago does not publish a severity class.

**How fresh is the data?** Both cities update daily, with a delay of one to three days after the inspection.

---

## SEO keywords

building code violations scraper, NYC HPD violations, HPD violation list, Chicago building violations, property violation leads, code violation leads, distressed property list, NYC building owner lookup, housing violations API, roofing leads New York

---

## Support

- Actor page: https://apify.com/Turboextract/building-code-violations
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
