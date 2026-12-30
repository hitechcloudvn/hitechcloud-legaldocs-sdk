<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Legal Docs"></p>

# Showcase: SDK HiTechCloud Legal Docs

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Hiển thị điều khoản hiện hành và lưu biên nhận kiểm chứng được khi người dùng chấp nhận.

Tải về: [PowerPoint](hitechcloud-legaldocs-sdk-vi.pptx) · [PDF](hitechcloud-legaldocs-sdk-vi.pdf)

## Người dùng đã chấp nhận bản nào?

| Trước đây | Với dự án này |
| --- | --- |
| Ô đánh dấu chỉ lưu được giá trị true | Mỗi lần chấp nhận ghi rõ phiên bản văn bản và trả về biên nhận |
| Không biết ai chưa chấp nhận điều khoản mới | getSubjectStatus cho biết ngay với từng người dùng |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Ba lời gọi, một bản ghi

<img src="images/features-vi.png" alt="Danh sách văn bản; Ghi nhận chấp nhận; Biên nhận; Trạng thái từng người; Cho cả máy chủ và di động; Thử lại có kiểm soát">

## Khi đăng ký tài khoản

<img src="images/flow-vi.png" alt="Lấy văn bản → Hiển thị → Ghi nhận → Giữ biên nhận">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 3 endpoint |
| Nhóm endpoint: 2 | documents, acceptances |
| hitechcloud-legaldocs-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Tạo khoá API tại legaldocs.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/legaldocs-sdk
cargo add hitechcloud-legaldocs

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-legaldocs-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1

export HITECHCLOUD_LEGALDOCS_KEY=...
```

## Nên biết trước

- **Chỉ gọi từ máy chủ.** Khoá chỉ hiện một lần và không được đưa ra trình duyệt; mỗi tài khoản tối đa 5 khoá
- **Là bản ghi, không phải tư vấn luật.** Dịch vụ lưu việc chấp nhận; nội dung văn bản do bạn chịu trách nhiệm
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-legaldocs-sdk-vi.pdf)
