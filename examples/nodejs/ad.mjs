// Coches.com Ad API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node ad.mjs

const params = new URLSearchParams({
  "query": "https://www.coches.com/coches-segunda-mano/ocasion-audi-q2-150-35-tfsi-advanced-s-tronic-110kw.htm?id=FBxQt4d2gxD-",
});

const response = await fetch(`https://api.piloterr.com/v2/cochescom/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
