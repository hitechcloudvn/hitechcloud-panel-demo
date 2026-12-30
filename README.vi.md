<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="Bản demo HiTechCloud Panel: Hai cách dùng thử HiTechCloud Panel: trên trình duyệt, hoặc máy chủ thật trong Codespaces"></p>

# Bản demo HiTechCloud Panel

[English](README.md) · **Tiếng Việt**

Demo trên trình duyệt mở panel người dùng và HiTechAdmin với dữ liệu giả lập. Phía sau không có máy chủ nào, thay đổi của bạn chỉ nằm trong trình duyệt. Muốn xem quá trình cài đặt thật, mở kho này trong GitHub Codespaces: panel được cài từ bản phát hành công khai đã ký số. Kho này không chứa mã nguồn của panel.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-panel-demo-vi.pptx), [PDF](docs/presentation/hitechcloud-panel-demo-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Xem được những gì: Panel người dùng; HiTechAdmin; Tiếng Việt và tiếng Anh; Đặt lại demo"></p>

<p align="center">
<img src="docs/presentation/images/shot-user-dashboard.png" width="32%" alt="Panel người dùng, tổng quan với dữ liệu giả lập">
<img src="docs/presentation/images/shot-user-domains.png" width="32%" alt="Panel người dùng, tên miền">
<img src="docs/presentation/images/shot-user-auto-installer.png" width="32%" alt="Panel người dùng, cài ứng dụng">
<img src="docs/presentation/images/shot-admin-webservers.png" width="32%" alt="HiTechAdmin, cấu hình WebEngine">
<img src="docs/presentation/images/shot-admin-plans.png" width="32%" alt="HiTechAdmin, các gói hosting">
</p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tải trang → Yêu cầu → Trả lời → Thay đổi"></p>

## Demo trên trình duyệt

| Panel | Địa chỉ | Đăng nhập |
| --- | --- | --- |
| Panel người dùng | <https://demo.panel.hitechcloud.vn/user/> | `demo` / `demo` |
| HiTechAdmin | <https://demo.panel.hitechcloud.vn/admin/> | `demo` / `demo` |

Các bản build trong `site/user`, `site/admin` và `site/demo-assets` đã thu gọn và được cập nhật tự động. Đừng sửa bằng tay.

## Máy chủ thật trong GitHub Codespaces

[![Mở trong GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/hitechcloudvn/hitechcloud-panel-demo?quickstart=1)

Cần Codespace tối thiểu 4 nhân, 8 GB RAM và 32 GB đĩa. Codespace khởi động một hệ thống Ubuntu 24.04 có systemd, tải bản phát hành `panel-v*` mới nhất từ [hitechcloud-panel-releases](https://github.com/hitechcloudvn/hitechcloud-panel-releases), kiểm tra chữ ký, mã băm rồi cài đặt. Khi xong, terminal in hai địa chỉ (cổng 2083 và 2087, xem tab PORTS) và thông tin đăng nhập.

| Việc cần làm | Lệnh |
| --- | --- |
| Theo dõi cài đặt | `tail -f /var/tmp/hc-demo/setup.log` |
| Chạy lại | `bash .devcontainer/scripts/setup.sh` |

Chi phí tính vào hạn mức Codespaces của **tài khoản GitHub của bạn**, không phải của HiTechCloud. Thông tin đăng nhập chỉ dành cho Codespace của bạn. Muốn cài đặt thật, xem [tài liệu](https://panel.hitechcloud.vn/docs/).

## Giấy phép

Các bản build theo [Giấy phép nhị phân HiTechCloud Panel](LICENSE).

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md)
