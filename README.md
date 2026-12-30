<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cochescom-scraper"><img src="images/banner.png" alt="Coches.com Scraper API by Piloterr – scrape Coches.com data as JSON" width="100%"></a>
</p>

# Coches.com Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cochescom-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Coches.com Scraper API** lets you extract public data from Coches.com as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Coches.com Ad API** — Get one used car from a Coches.com ad URL: price, year, mileage, fuel, power, seller, description and photos, for price tracking.
- **Coches.com Search API** — Search used cars on Coches.com by make or listing URL and get price, year, mileage, fuel, power, province and dealer for each ad.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Coches.com Ad API](#cochescom-ad-api) | `/v2/cochescom/ad` | 200 | Get one used car from a Coches.com ad URL |
| [Coches.com Search API](#cochescom-search-api) | `/v2/cochescom/search` | 200 | Search used cars on Coches.com by make or listing URL and get price, year, mileage, fuel, power, province and dealer for each ad. |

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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cochescom-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Coches.com Ad API

Get one used car from a Coches.com ad URL: price, year, mileage, fuel, power, seller, description and photos, for price tracking.

`GET | POST https://api.piloterr.com/v2/cochescom/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a car ad on coches.com, with an id parameter or in the ocasion-....htm form, such as a url value returned by Coches.com Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/cochescom/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.coches.com/coches-segunda-mano/ocasion-audi-q2-150-35-tfsi-advanced-s-tronic-110kw.htm?id=FBxQt4d2gxD-",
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
  images?: string[];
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
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.coches.com/coches-segunda-mano/ocasion-audi-q2-150-35-tfsi-advanced-s-tronic-110kw.htm?id=FBxQt4d2gxD-",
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

{"query": "https://www.coches.com/coches-segunda-mano/ocasion-audi-q2-150-35-tfsi-advanced-s-tronic-110kw.htm?id=FBxQt4d2gxD-"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "FBxQt4d2gxD-",
  "url": "https://www.coches.com/coches-segunda-mano/ocasion-audi-q2-150-35-tfsi-advanced-s-tronic-110kw.htm?id=FBxQt4d2gxD-",
  "fuel": "Gasolina",
  "make": "AUDI",
  "name": "AUDI Q2 Advanced 35 TFSI 110 kW (150 CV) S tronic",
  "year": 2023,
  "color": "negro",
  "doors": 5,
  "image": "https://images.coches.com/_ccom_/2ce18011-6a6a-4d81-bbfa-2868d95e5b33/8e2dc2af-8322-462f-9710-576ffea52963.jpg",
  "model": "Q2",
  "price": 20900,
  "seats": 5,
  "images": [
    "https://images.coches.com/_ccom_/2ce18011-6a6a-4d81-bbfa-2868d95e5b33/8e2dc2af-8322-462f-9710-576ffea52963.jpg",
    "https://images.coches.com/_ccom_/2ce18011-6a6a-4d81-bbfa-2868d95e5b33/3efa3ca6-ba1f-4663-ad7a-959603f41341.jpg"
  ],
  "version": "35 TFSI Advanced S tronic 110kW",
  "currency": "EUR",
  "location": "Madrid",
  "power_cv": 150,
  "body_type": "Todoterreno",
  "posted_at": "2026-12-04",
  "mileage_km": 55401,
  "description": "LLEGA LA LIQUIDACION TOTAL FIN DE AÑO DE OCASIONPLUS.\nLOS MEJORES PRECIOS DEL AÑO, ¡AHORA!\nSOLO HASTA FIN DE AÑO\n\nOCASIONPLUS - 20.000 CO…",
  "seller_name": "example",
  "seller_type": "authorized",
  "transmission": "Automática",
  "pollution_tag": "C"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Identifier of the ad on Coches.com. |
| `url` | string | URL of the ad that was read. |
| `fuel` | string | Fuel type, in Spanish. |
| `make` | string | Car make. |
| `name` | string | Make, model and version in one label. |
| `year` | integer | Registration year. |
| `color` | string | Body colour, in Spanish. |
| `doors` | integer | Number of doors. |
| `image` | string | URL of the main photo. |
| `model` | string | Car model. |
| `price` | integer | Cash price in euros. |
| `seats` | integer | Number of seats. |
| `images` | string[] | URLs of the photos. |
| `version` | string | Version or trim of the model. |
| `currency` | string | Currency of the prices, EUR. |
| `location` | string | Spanish province of the car. |
| `power_cv` | integer | Engine power in CV (metric horsepower). |
| `body_type` | string | Body style, in Spanish. |
| `posted_at` | string | Date the ad was created, YYYY-MM-DD. |
| `mileage_km` | integer | Mileage in kilometres. |
| `description` | string | Free text of the ad, with line breaks. |
| `seller_name` | string | Name of the dealer. |
| `seller_type` | string | Dealer category given by the site, such as authorized. |
| `transmission` | string | Gearbox type, in Spanish. |
| `pollution_tag` | string | Spanish environmental label, such as C. |

## Coches.com Search API

Search used cars on Coches.com by make or listing URL and get price, year, mileage, fuel, power, province and dealer for each ad.

`GET | POST https://api.piloterr.com/v2/cochescom/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A make, or a make and model, or the URL of a used-car listing page on coches.com. Up to 500 characters. |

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
    financing_price?: unknown;
    mileage_display?: string;
    financing_price_display?: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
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
      "id": "f4k551ooyfnV",
      "url": "https://www.coches.com/coches-segunda-mano/ocasion-bmw-serie-2-150-218da-active-tourer.htm?id=f4k551ooyfnV",
      "fuel": "Diésel",
      "make": "BMW",
      "name": "BMW Serie 2 218dA Active Tourer",
      "year": 2023,
      "color": "gris",
      "image": "https://images.coches.com/_ccom_/ed36d837-af08-407e-8a02-354751162286/12832681-32df-4239-b976-0811797b1dac.jpg",
      "model": "Serie 2",
      "price": 20900,
      "version": "218dA Active Tourer",
      "currency": "EUR",
      "location": "Palmas, Las",
      "power_cv": 150,
      "mileage_km": 43000,
      "seller_name": "example",
      "seller_type": "authorized",
      "transmission": "Automática",
      "price_display": "20.900 €",
      "financing_price": null,
      "mileage_display": "43.000 km",
      "financing_price_display": null
    },
    {
      "id": "2LcciPIEAGPA",
      "url": "https://www.coches.com/coches-segunda-mano/ocasion-bmw-serie-1-136-118i.htm?id=2LcciPIEAGPA",
      "fuel": "Gasolina",
      "make": "BMW",
      "name": "BMW Serie 1 118i",
      "year": 2023,
      "color": "blanco",
      "image": "https://images.coches.com/_ccom_/53f5590d-b73d-454c-9a23-d9a91113ad6b/95cf5fa0-579f-408d-8ba8-161ffe7bee01.jpg",
      "model": "Serie 1",
      "price": 19900,
      "version": "118i",
      "currency": "EUR",
      "location": "Palmas, Las",
      "power_cv": 136,
      "mileage_km": 19000,
      "seller_name": "example",
      "seller_type": "authorized",
      "transmission": "Manual",
      "price_display": "19.900 €",
      "financing_price": null,
      "mileage_display": "19.000 km",
      "financing_price_display": null
    }
  ],
  "pagination": {
    "next": "https://www.coches.com/coches-segunda-mano/bmw.htm?page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 365,
    "total_results": 7299
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, currency, financing_price, financing_price_display, location, make, model, version, year, mileage_km, mile |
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
| `results[].financing_price` | null |  |
| `results[].mileage_display` | string |  |
| `results[].financing_price_display` | null |  |
| `pagination` | object | page, per_page (ads returned), total_results and total_pages as announced by the site, and next, the URL of the following page or null. |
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
- **One API key, hundreds of sources** — Coches.com plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=cochescom-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Coches.com?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/cochescom/ad` **200**, `/v2/cochescom/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=cochescom-scraper) for plans.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=cochescom-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cochescom-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cochescom-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cochescom-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Coches.com is a trademark of its respective owner. This repository is not affiliated with or endorsed by Coches.com. Examples are released under the MIT license.</sub>
