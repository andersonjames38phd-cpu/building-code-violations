"""Building Code Violations Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Buildings with roof violations in the last 14 days
run = client.actor("Turboextract/building-code-violations").call(run_input={
    "keywords": [
        "roof"
    ],
    "inspectedWithinDays": 14,
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("address"), item.get("violationCount"), item.get("ownerCompany"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
