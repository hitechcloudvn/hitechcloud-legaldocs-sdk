> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud Legal Docs SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Publish versioned legal documents (terms, privacy policy…) and record per-user acceptances with verifiable receipts from your own servers.

Official SDKs for **HiTechCloud Legal Docs** in 11 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. 3 endpoints in 2 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://legaldocs-public.hitechcloud.vn/v1/open` |
| Authentication | `Authorization: Bearer ldk_<random>` |
| Portal (keys, settings) | <https://legaldocs.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/sdk> |
| Laravel package | [hitechcloudvn/hitechcloud-legaldocs-laravel](https://github.com/hitechcloudvn/hitechcloud-legaldocs-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_LEGALDOCS_URL` | Base URL (default `https://legaldocs-public.hitechcloud.vn/v1/open`) |
| `HITECHCLOUD_LEGALDOCS_KEY` | API key (ldk_<random>) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Keys (max 5 per tenant by default) are created in the portal (Legal Docs → API keys) and shown once; stored only as a hash. Suspended tenant → 423 tenant_suspended.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/releases/download/v0.2.1/hitechcloud-legaldocs-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-legaldocs @ git+https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/legaldocs-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/legaldocs-sdk)) |
| Java 17+ | download `hitechcloud-legaldocs-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-legaldocs:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.Legaldocs.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.Legaldocs` once published) |
| Ruby 3.1+ | `gem "hitechcloud-legaldocs", git: "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-legaldocs` ([crates.io](https://crates.io/crates/hitechcloud-legaldocs)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-legaldocs-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk.git", from: "0.2.1")`, product `HiTechCloudLegaldocs` |
| Dart 3.3+ / Flutter | `hitechcloud_legaldocs: {git: {url: https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_legaldocs` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Legaldocs } from "hitechcloud-legaldocs";

const client = new Legaldocs({ apiKey: process.env.HITECHCLOUD_LEGALDOCS_KEY });
const result = await client.documents.listDocuments();
```

**Python**

```python
from hitechcloud_legaldocs import Legaldocs

client = Legaldocs()  # reads HITECHCLOUD_LEGALDOCS_* from the environment
result = client.documents.list_documents()
```

**Go**

```go
client, err := legaldocs.NewClient(legaldocs.Options{}) // reads HITECHCLOUD_LEGALDOCS_*
result, err := client.Documents.ListDocuments(ctx)
```

**Kotlin**

```kotlin
val client = Legaldocs() // reads HITECHCLOUD_LEGALDOCS_*
val result = client.documents.listDocuments() // suspend
```

**Swift**

```swift
let client = try Legaldocs() // reads HITECHCLOUD_LEGALDOCS_*
let result = try await client.documents.listDocuments()
```

**Dart / Flutter**

```dart
final client = Legaldocs(); // reads HITECHCLOUD_LEGALDOCS_*
final result = await client.documents.listDocuments();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `documents` | GET | `/documents` | Active documents with their current version: slug, kind, lang, current_version, verify_code, title, effective_at, sha256, url, pdf_url. |
| `acceptances` | POST | `/acceptances` | Record that a subject accepted a document version; returns {receipt, document, version, verify_code, content_sha256, accepted_at, proof}. |
| `acceptances` | GET | `/subjects` | Acceptance status of one subject for every active document: slug, current_version, accepted_version, accepted_at, up_to_date. |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":"<code>"[,"detail":"<field>"]}  (bad_api_key 401, tenant_suspended 423, rate_limited/monthly_quota_reached 429, bad_slug/bad_version/field_required/field_too_long 400, document_not_found 404)`.
## Limits

120 requests/min per API key (429 rate_limited); plan quota 100,000 acceptances/month (429 monthly_quota_reached).

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
