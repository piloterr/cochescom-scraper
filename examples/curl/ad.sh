#!/usr/bin/env bash
# Coches.com Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/cochescom/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode 'query=https://www.coches.com/coches-segunda-mano/ocasion-audi-q2-150-35-tfsi-advanced-s-tronic-110kw.htm?id=FBxQt4d2gxD-'
