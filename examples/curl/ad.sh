#!/usr/bin/env bash
# Coches.com Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/cochescom/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode 'query=https://www.coches.com/coches-segunda-mano/ocasion-renault-megane-115-15dci-blue-business-85kw.htm?id=hs26Sn7GJHBf'
