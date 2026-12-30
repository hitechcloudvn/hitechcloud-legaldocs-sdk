<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Legal Docs: Hiển thị điều khoản hiện hành và lưu biên nhận kiểm chứng được khi người dùng chấp nhận"></p>

# SDK HiTechCloud Legal Docs

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi HiTechCloud Legal Docs, dịch vụ xuất bản điều khoản, chính sách có phiên bản và ghi lại ai đã chấp nhận bản nào. Dành cho sản phẩm cần chứng minh về sau người dùng đã đồng ý với điều gì. Bạn cần khoá máy chủ tạo trong cổng; hãy gọi API từ backend, không gọi từ trình duyệt.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-legaldocs-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-legaldocs-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Ba lời gọi, một bản ghi: Danh sách văn bản; Ghi nhận chấp nhận; Biên nhận; Trạng thái từng người; Cho cả máy chủ và di động; Thử lại có kiểm soát"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Lấy văn bản → Hiển thị → Ghi nhận → Giữ biên nhận"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://legaldocs-public.hitechcloud.vn/v1/open` |
| Xác thực | Bearer token: `ldk_…` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://legaldocs.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-legaldocs-laravel](https://github.com/hitechcloudvn/hitechcloud-legaldocs-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/releases/download/v0.2.1/hitechcloud-legaldocs-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-legaldocs @ git+https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/legaldocs-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/legaldocs-sdk)) |
| Java 17+ | tải `hitechcloud-legaldocs-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-legaldocs:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Legaldocs.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.Legaldocs` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-legaldocs", git: "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-legaldocs` ([crates.io](https://crates.io/crates/hitechcloud-legaldocs)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-legaldocs-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk.git", from: "0.2.1")`, product `HiTechCloudLegaldocs` |
| Dart 3.3+ / Flutter | `hitechcloud_legaldocs: {git: {url: https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_legaldocs` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Legaldocs } from "hitechcloud-legaldocs";

const client = new Legaldocs({ apiKey: process.env.HITECHCLOUD_LEGALDOCS_KEY });
const result = await client.documents.listDocuments();
```

**Python**

```python
from hitechcloud_legaldocs import Legaldocs

client = Legaldocs()  # đọc HITECHCLOUD_LEGALDOCS_* từ biến môi trường
result = client.documents.list_documents()
```

**Go**

```go
client, err := legaldocs.NewClient(legaldocs.Options{}) // đọc HITECHCLOUD_LEGALDOCS_*
result, err := client.Documents.ListDocuments(ctx)
```

**Kotlin**

```kotlin
val client = Legaldocs() // đọc HITECHCLOUD_LEGALDOCS_*
val result = client.documents.listDocuments() // suspend
```

**Swift**

```swift
let client = try Legaldocs() // đọc HITECHCLOUD_LEGALDOCS_*
let result = try await client.documents.listDocuments()
```

**Dart / Flutter**

```dart
final client = Legaldocs(); // đọc HITECHCLOUD_LEGALDOCS_*
final result = await client.documents.listDocuments();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_LEGALDOCS_URL` | URL gốc (mặc định `https://legaldocs-public.hitechcloud.vn/v1/open`) |
| `HITECHCLOUD_LEGALDOCS_KEY` | Khoá API: `ldk_…` |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo khoá trong cổng (Legal Docs, mục khoá API). Khoá chỉ hiện một lần và chỉ được lưu dạng băm; mặc định tối đa 5 khoá mỗi tài khoản. Tài khoản bị tạm ngưng trả `423 tenant_suspended`.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `documents` | GET | `/documents` | Văn bản đang hiệu lực và phiên bản hiện hành: slug, kind, lang, current_version, verify_code, title, effective_at, sha256, url, pdf_url. |
| `acceptances` | POST | `/acceptances` | Ghi nhận chủ thể đã chấp nhận một phiên bản văn bản; trả {receipt, document, version, verify_code, content_sha256, accepted_at, proof}. |
| `acceptances` | GET | `/subjects` | Trạng thái chấp nhận của một chủ thể với từng văn bản: slug, current_version, accepted_version, accepted_at, up_to_date. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error":"<code>"[,"detail":"<field>"]}  (bad_api_key 401, tenant_suspended 423, rate_limited/monthly_quota_reached 429, bad_slug/bad_version/field_required/field_too_long 400, document_not_found 404)`.

## Giới hạn

120 yêu cầu/phút mỗi khoá (429 rate_limited); gói 100.000 lượt chấp nhận/tháng (429 monthly_quota_reached).

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
