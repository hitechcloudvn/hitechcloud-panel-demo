<p align="center"><img src="images/banner-vi.png" alt="Bản demo HiTechCloud Panel"></p>

# Showcase: Bản demo HiTechCloud Panel

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Hai cách dùng thử HiTechCloud Panel: trên trình duyệt, hoặc máy chủ thật trong Codespaces.

Tải về: [PowerPoint](hitechcloud-panel-demo-vi.pptx) · [PDF](hitechcloud-panel-demo-vi.pdf)

## Nên chọn cách nào

| Trước đây | Với dự án này |
| --- | --- |
| Bạn muốn xem panel trông ra sao | Mở demo trên trình duyệt, đăng nhập demo / demo |
| Bạn muốn thử cài đặt thật | Mở một Codespace, mất 15 đến 30 phút |
| Bạn muốn chạy website cho khách | Không dùng cả hai. Hãy cài lên máy chủ của bạn |

## Xem được những gì

<img src="images/features-vi.png" alt="Panel người dùng; HiTechAdmin; Tiếng Việt và tiếng Anh; Đặt lại demo">

## Hình ảnh thực tế

**Panel người dùng, tổng quan với dữ liệu giả lập**

<img src="../../docs/presentation/images/shot-user-dashboard.png" alt="Panel người dùng, tổng quan với dữ liệu giả lập">

**Panel người dùng, tên miền**

<img src="../../docs/presentation/images/shot-user-domains.png" alt="Panel người dùng, tên miền">

**Panel người dùng, cài ứng dụng**

<img src="../../docs/presentation/images/shot-user-auto-installer.png" alt="Panel người dùng, cài ứng dụng">

**HiTechAdmin, cấu hình WebEngine**

<img src="../../docs/presentation/images/shot-admin-webservers.png" alt="HiTechAdmin, cấu hình WebEngine">

**HiTechAdmin, các gói hosting**

<img src="../../docs/presentation/images/shot-admin-plans.png" alt="HiTechAdmin, các gói hosting">

## Demo trên trình duyệt trả lời thế nào

<img src="images/flow-vi.png" alt="Tải trang → Yêu cầu → Trả lời → Thay đổi">

## Các tệp

| Thành phần | Nhiệm vụ |
| --- | --- |
| site/user | Bản build tĩnh của panel người dùng |
| site/admin | Bản build tĩnh của HiTechAdmin |
| site/demo-assets | Script trả lời yêu cầu bằng dữ liệu giả lập |
| .devcontainer | Cấu hình Codespaces: máy, script và cổng |

## Dùng thử

1. Mở demo.panel.hitechcloud.vn
2. Chọn panel người dùng hoặc panel quản trị
3. Đăng nhập demo / demo rồi bấm xem từng trang

```bash
# in the browser: https://demo.panel.hitechcloud.vn
# sign in with demo / demo

# or serve the static demo on your own computer
git clone https://github.com/hitechcloudvn/\
hitechcloud-panel-demo.git
cd hitechcloud-panel-demo/site
python3 -m http.server 8080
```

## Điều cần biết

- **Câu trả lời giả lập.** Số liệu và danh sách chỉ là ví dụ. Vài trang quản trị hiện giá trị trống hoặc lạ
- **Codespaces có chi phí.** Tính vào hạn mức tài khoản GitHub của bạn. Dùng xong hãy dừng hoặc xoá
- **Không phải cấu hình máy chủ.** Đừng chép cấu hình Codespaces sang máy chủ thật

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-panel-demo-vi.pdf)
