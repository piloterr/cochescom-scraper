<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Coches.com Scraper API by Piloterr – scrape Coches.com data as JSON" width="100%"></a>
</p>

# Coches.com Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Coches.com Scraper API** lets you extract public data from Coches.com as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Coches.com Ad API** — Read one Coches.com used-car ad, with price, year, mileage, fuel, and the description.
- **Coches.com Search API** — Search Coches.com used cars in Spain by make or listing URL, with price, year, mileage, and location.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Coches.com Ad API](#cochescom-ad-api) | `/v2/cochescom/ad` | 200 | Read one Coches.com used-car ad, with price, year, mileage, fuel, and the description. |
| [Coches.com Search API](#cochescom-search-api) | `/v2/cochescom/search` | 200 | Search Coches.com used cars in Spain by make or listing URL, with price, year, mileage, and location. |

## Table of contents

- [How it works](#how-it-works)
- [Coches.com Ad API](#cochescom-ad-api)
- [Coches.com Search API](#cochescom-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Coches.com Ad API

Read one Coches.com used-car ad, with price, year, mileage, fuel, and the description.

`GET | POST https://api.piloterr.com/v2/cochescom/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Coches.com ad URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/cochescom/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.coches.com/coches-segunda-mano/ocasion-renault-megane-115-15dci-blue-business-85kw.htm?id=hs26Sn7GJHBf",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CochesComAd = {
  id?: string;
  url?: string;
  fuel?: string;
  make?: string;
  name?: string;
  year?: number;
  color?: string;
  doors?: number;
  image?: string;
  model?: string;
  price?: number;
  seats?: number;
  version?: string;
  currency?: string;
  location?: string;
  power_cv?: number;
  body_type?: string;
  posted_at?: string;
  mileage_km?: number;
  description?: string;
  seller_name?: string;
  seller_type?: string;
  transmission?: string;
  pollution_tag?: string;
  price_display?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.coches.com/coches-segunda-mano/ocasion-renault-megane-115-15dci-blue-business-85kw.htm?id=hs26Sn7GJHBf",
});

const response = await fetch(`https://api.piloterr.com/v2/cochescom/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CochesComAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/cochescom/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.coches.com/coches-segunda-mano/ocasion-renault-megane-115-15dci-blue-business-85kw.htm?id=hs26Sn7GJHBf"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "hs26Sn7GJHBf",
  "url": "https://www.coches.com/coches-segunda-mano/ocasion-renault-megane-115-15dci-blue-business-85kw.htm?id=hs26Sn7GJHBf",
  "fuel": "Diésel",
  "make": "RENAULT",
  "name": "RENAULT Mégane Intens Blue dCi 85 kW (115CV)",
  "year": 2022,
  "color": "negro",
  "doors": 5,
  "image": "https://images.coches.com/_ccom_/43788c9f-489c-4ad8-b1e7-ca395456e4fc/4a9aebfb-7283-4d11-952b-f1d4f2f82170.jpg",
  "model": "Mégane",
  "price": 10990,
  "seats": 5,
  "version": "1.5dCi Blue Business 85kW",
  "currency": "EUR",
  "location": "Huelva",
  "power_cv": 115,
  "body_type": "Mediano",
  "posted_at": "2026-01-29",
  "mileage_km": 83454,
  "description": "Además, del 16 al 19 de diciembre, +10.000 vehículos en liquidación.",
  "seller_name": "example",
  "seller_type": "authorized",
  "transmission": "Manual",
  "pollution_tag": "C",
  "price_display": "10.990 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `fuel` | string |  |
| `make` | string |  |
| `name` | string |  |
| `year` | integer |  |
| `color` | string |  |
| `doors` | integer |  |
| `image` | string |  |
| `model` | string |  |
| `price` | integer |  |
| `seats` | integer |  |
| `version` | string |  |
| `currency` | string |  |
| `location` | string |  |
| `power_cv` | integer |  |
| `body_type` | string |  |
| `posted_at` | string |  |
| `mileage_km` | integer |  |
| `description` | string |  |
| `seller_name` | string |  |
| `seller_type` | string |  |
| `transmission` | string |  |
| `pollution_tag` | string |  |
| `price_display` | string |  |

## Coches.com Search API

Search Coches.com used cars in Spain by make or listing URL, with price, year, mileage, and location.

`GET | POST https://api.piloterr.com/v2/cochescom/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Make keyword or a Coches.com listing URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/cochescom/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "renault",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CochesComSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    make?: string;
    name?: string;
    year?: number;
    color?: string;
    image?: string;
    model?: string;
    price?: number;
    version?: string;
    currency?: string;
    location?: string;
    power_cv?: number;
    mileage_km?: number;
    seller_name?: string;
    seller_type?: string;
    transmission?: string;
    price_display?: string;
    financing_price?: number;
    mileage_display?: string;
    financing_price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "renault",
});

const response = await fetch(`https://api.piloterr.com/v2/cochescom/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CochesComSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/cochescom/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "renault"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "hs26Sn7GJHBf",
      "url": "https://www.coches.com/coches-segunda-mano/ocasion-renault-megane-115-15dci-blue-business-85kw.htm?id=hs26Sn7GJHBf",
      "fuel": "Diésel",
      "make": "RENAULT",
      "name": "RENAULT Mégane Intens Blue dCi 85 kW (115CV)",
      "year": 2022,
      "color": "negro",
      "image": "https://images.coches.com/_ccom_/43788c9f-489c-4ad8-b1e7-ca395456e4fc/4a9aebfb-7283-4d11-952b-f1d4f2f82170.jpg",
      "model": "Mégane",
      "price": 10990,
      "version": "1.5dCi Blue Business 85kW",
      "currency": "EUR",
      "location": "Huelva",
      "power_cv": 115,
      "mileage_km": 83454,
      "seller_name": "example",
      "seller_type": "authorized",
      "transmission": "Manual",
      "price_display": "10.990 €",
      "financing_price": 9990,
      "mileage_display": "83.454 km",
      "financing_price_display": "9.990 €"
    }
  ],
  "pagination": {
    "next": "https://www.coches.com/coches-segunda-mano/renault.htm?page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": null,
    "total_results": 3807
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].make` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].color` | string |  |
| `results[].image` | string |  |
| `results[].model` | string |  |
| `results[].price` | integer |  |
| `results[].version` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].power_cv` | integer |  |
| `results[].mileage_km` | integer |  |
| `results[].seller_name` | string |  |
| `results[].seller_type` | string |  |
| `results[].transmission` | string |  |
| `results[].price_display` | string |  |
| `results[].financing_price` | integer |  |
| `results[].mileage_display` | string |  |
| `results[].financing_price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Coches.com plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Coches.com?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/cochescom/ad` **200**, `/v2/cochescom/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Coches.com API return?

Each endpoint returns structured JSON: **Coches.com Ad** — `id`, `url`, `fuel`, `make`, `name`, `year`; **Coches.com Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].make`, `results[].name`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Coches.com is a trademark of its respective owner. This repository is not affiliated with or endorsed by Coches.com. Examples are released under the MIT license.</sub>
