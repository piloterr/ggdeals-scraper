<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ggdeals-scraper"><img src="images/banner.png" alt="GG.deals Scraper API by Piloterr – scrape GG.deals data as JSON" width="100%"></a>
</p>

# GG.deals Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ggdeals-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr GG.deals Scraper API** lets you extract public data from GG.deals as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **GG.deals Game API** — Read one GG.deals game: first listed offer price and store, lowest price, offer count, rating, release date, developer and platforms.
- **GG.deals Search API** — Search GG.deals by game name: price, discount, historical low flag, release date, genres and platforms.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [GG.deals Game API](#ggdeals-game-api) | `/v2/ggdeals/game` | 200 | Read one GG.deals game |
| [GG.deals Search API](#ggdeals-search-api) | `/v2/ggdeals/search` | 200 | Search GG.deals by game name |

## Table of contents

- [How it works](#how-it-works)
- [GG.deals Game API](#ggdeals-game-api)
- [GG.deals Search API](#ggdeals-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ggdeals-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## GG.deals Game API

Read one GG.deals game: first listed offer price and store, lowest price, offer count, rating, release date, developer and platforms.

`GET | POST https://api.piloterr.com/v2/ggdeals/game` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A gg.deals game slug, or the URL of a game page (gg.deals/game/slug). Search URLs are refused. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ggdeals/game",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "hades",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GgDealsGame = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  store?: string;
  rating?: number;
  currency?: string;
  discount?: string;
  developer?: string;
  platforms?: string[];
  publisher?: string;
  description?: string;
  offer_count?: number;
  lowest_price?: number;
  rating_count?: number;
  release_date?: string;
  retail_price?: number;
  price_display?: string;
  historical_low?: boolean;
  lowest_price_display?: string;
  retail_price_display?: string;
};

const params = new URLSearchParams({
  "query": "hades",
});

const response = await fetch(`https://api.piloterr.com/v2/ggdeals/game?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GgDealsGame;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ggdeals/game
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "hades"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "62881",
  "url": "https://gg.deals/game/hades/",
  "name": "Hades",
  "image": "https://img.gg.deals/85/ea/5271f51c3dc56f0f60eb6bfcae20f1f766cb_1232xr706_Q100.jpg",
  "price": 6.12,
  "store": "Steam",
  "rating": 4.5,
  "currency": "EUR",
  "discount": "-75%",
  "developer": "Supergiant Games",
  "platforms": [
    "Windows",
    "Mac"
  ],
  "publisher": "Supergiant Games",
  "description": "Searching for a cheap Hades Steam key? Compare prices from 13 stores to find the best deal among 27 offers listed on GG.deals. According …",
  "offer_count": 27,
  "lowest_price": 3.07,
  "rating_count": 62,
  "release_date": "2018-12-07",
  "retail_price": 24.5,
  "price_display": "6,12€",
  "historical_low": true,
  "lowest_price_display": "3,07€",
  "retail_price_display": "24,50€"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | GG.deals game id. |
| `url` | string | Canonical URL of the game page. |
| `name` | string | Game title. |
| `image` | string | Share image of the page. |
| `price` | number | Price of the first offer row on the page, or the lowest price when no row is read. |
| `store` | string | Store of the first offer row, or null. |
| `rating` | number | Rating declared by the page, or null. |
| `currency` | string | Currency code of the prices, for example EUR. |
| `discount` | string | Discount label of the first offer row, or null. |
| `developer` | string | Developer, or null. |
| `platforms` | string[] | Platforms listed in the game details. |
| `publisher` | string | Publisher, or null. |
| `description` | string | Page summary of the offers. |
| `offer_count` | integer | Number of offers the page declares. |
| `lowest_price` | number | Lowest price the page declares for all offers. |
| `rating_count` | integer | Number of ratings, or null. |
| `release_date` | string | Release date as YYYY-MM-DD, or null. |
| `retail_price` | number | Base price of the first offer row, or null. |
| `price_display` | string | price as written with its currency symbol. |
| `historical_low` | boolean | True when the first offer row is marked as a historical low. |
| `lowest_price_display` | string | lowest_price with its currency symbol. |
| `retail_price_display` | string | retail_price as written, or null. |

## GG.deals Search API

Search GG.deals by game name: price, discount, historical low flag, release date, genres and platforms.

`GET | POST https://api.piloterr.com/v2/ggdeals/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A game name, or a gg.deals search URL. |
| `page` | number | — | Page of results. Defaults to 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ggdeals/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "hades",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GgDealsSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    genres?: string[];
    currency?: string;
    discount?: string;
    platforms?: string[];
    release_date?: string;
    price_display?: string;
    historical_low?: boolean;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "hades",
});

const response = await fetch(`https://api.piloterr.com/v2/ggdeals/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GgDealsSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ggdeals/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "hades"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "62881",
      "url": "https://gg.deals/game/hades/",
      "name": "Hades",
      "image": "https://img.gg.deals/85/ea/5271f51c3dc56f0f60eb6bfcae20f1f766cb_249xr143.jpg",
      "price": 6.12,
      "genres": [
        "Action",
        "Indie"
      ],
      "currency": "EUR",
      "discount": "-75%",
      "platforms": [
        "Windows",
        "Mac"
      ],
      "release_date": "2018-12-07",
      "price_display": "6,12€",
      "historical_low": true
    }
  ],
  "pagination": {
    "next": "https://gg.deals/games/?title=hades&page=2",
    "page": 1,
    "per_page": 48,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Games of this page: id, name, url, image, currency, price, price_display, discount, historical_low, release_date, genres and platforms. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].genres` | string[] |  |
| `results[].currency` | string |  |
| `results[].discount` | string |  |
| `results[].platforms` | string[] |  |
| `results[].release_date` | string |  |
| `results[].price_display` | string |  |
| `results[].historical_low` | boolean |  |
| `pagination` | object | page, per_page (number of games on this page), total_results and total_pages (both null) and next. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Game | Search |
|---|---|---|
| cURL (Bash) | [`game`](examples/curl/game.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`game`](examples/php/game.php) | [`search`](examples/php/search.php) |
| C# | [`game`](examples/csharp/Game.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`game`](examples/go/game.go) | [`search`](examples/go/search.go) |
| Java | [`game`](examples/java/GameExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`game`](examples/ruby/game.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`game`](examples/nodejs/game.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — GG.deals plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ggdeals-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape GG.deals?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/ggdeals/game` **200**, `/v2/ggdeals/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=ggdeals-scraper) for plans.

### What data does the GG.deals API return?

Each endpoint returns structured JSON: **GG.deals Game** — `id`, `url`, `name`, `image`, `price`, `store`; **GG.deals Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### How do I paginate GG.deals results?

Use the `page` parameter and keep requesting while the response indicates more results.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ggdeals-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ggdeals-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ggdeals-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ggdeals-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>GG.deals is a trademark of its respective owner. This repository is not affiliated with or endorsed by GG.deals. Examples are released under the MIT license.</sub>
