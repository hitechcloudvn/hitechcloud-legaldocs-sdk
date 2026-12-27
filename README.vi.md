> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Legal Docs

[![CI](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Xuất bản văn bản pháp lý có phiên bản (điều khoản, chính sách bảo mật…) và ghi nhận việc người dùng chấp nhận kèm biên nhận kiểm chứng được từ máy chủ của bạn.

Bộ SDK chính thức cho **HiTechCloud Legal Docs** bằng 8 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. Gồm 3 endpoint trong 2 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://legaldocs-public.hitechcloud.vn/v1/open` |
| Xác thực | `Authorization: Bearer ldk_<random>` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://legaldocs.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/sdk> |
| Package Laravel | [hitechcloudvn/hitechcloud-legaldocs-laravel](https://github.com/hitechcloudvn/hitechcloud-legaldocs-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_LEGALDOCS_URL` | URL gốc (mặc định `https://legaldocs-public.hitechcloud.vn/v1/open`) |
| `HITECHCLOUD_LEGALDOCS_KEY` | Khoá API (ldk_<random>) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/releases); việc đăng lên npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io đã chuẩn bị sẵn và sẽ bật khi có token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/releases/download/v0.1.0/hitechcloud-legaldocs-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-legaldocs @ git+https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-legaldocs-sdk/go@v0.1.0` |
| PHP 8.1+ | thêm `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk"}` vào `repositories`, rồi `composer require hitechcloud/legaldocs-sdk:^0.1` |
| Java 17+ | tải `hitechcloud-legaldocs-0.1.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-legaldocs:0.1.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Legaldocs.0.1.0.nupkg` trong release (`dotnet add package HiTechCloud.Legaldocs` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-legaldocs", git: "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-legaldocs = { git = "https://github.com/hitechcloudvn/hitechcloud-legaldocs-sdk", tag = "v0.1.0" }` |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `documents` | GET | `/documents` | Văn bản đang hiệu lực và phiên bản hiện hành: slug, kind, lang, current_version, verify_code, title, effective_at, sha256, url, pdf_url. |
| `acceptances` | POST | `/acceptances` | Ghi nhận chủ thể đã chấp nhận một phiên bản văn bản; trả {receipt, document, version, verify_code, content_sha256, accepted_at, proof}. |
| `acceptances` | GET | `/subjects` | Trạng thái chấp nhận của một chủ thể với từng văn bản: slug, current_version, accepted_version, accepted_at, up_to_date. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

120 yêu cầu/phút mỗi khoá (429 rate_limited); gói 100.000 lượt chấp nhận/tháng (429 monthly_quota_reached).

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
