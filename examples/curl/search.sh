#!/usr/bin/env bash
# GG.deals Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/ggdeals/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=hades
