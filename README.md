# HiTechCloud Panel demo

[English below](#english)

Kho này phục vụ hai cách dùng thử HiTechCloud Panel. Kho **không chứa mã nguồn** của panel: chỉ có bản build tĩnh của giao diện (đã thu gọn, không source map) và cấu hình Codespaces cài panel từ bản phát hành công khai đã ký số.

## 1. Demo trên trình duyệt

**https://demo.panel.hitechcloud.vn**

| | Địa chỉ | Đăng nhập |
|---|---|---|
| HiTechCloud Panel (khách hàng) | https://demo.panel.hitechcloud.vn/user/ | `demo` / `demo` |
| HiTechAdmin (quản trị máy chủ) | https://demo.panel.hitechcloud.vn/admin/ | `demo` / `demo` |

Bản demo, dữ liệu giả lập. Không có máy chủ nào phía sau: mọi yêu cầu của trang được trả lời ngay trong trình duyệt, mọi thay đổi chỉ lưu trong trình duyệt của bạn (localStorage) và xoá được bằng nút **Đặt lại demo**. Bản build trong `site/user`, `site/admin`, `site/demo-assets` được cập nhật tự động; đừng sửa tay.

## 2. Máy chủ thật trong GitHub Codespaces

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/hitechcloudvn/hitechcloud-panel-demo?quickstart=1)

Codespace (tối thiểu 4 nhân, 8 GB RAM, 32 GB đĩa) chạy Docker bên trong, khởi động một máy Ubuntu 24.04 có systemd, tải bản phát hành `panel-v*` mới nhất từ [hitechcloud-panel-releases](https://github.com/hitechcloudvn/hitechcloud-panel-releases), kiểm chữ ký và SHA256SUMS rồi cài panel. Cài đặt mất khoảng 15 đến 30 phút; khi xong, terminal in địa chỉ hai cổng (2083 panel, 2087 quản trị, tab PORTS) và thông tin đăng nhập demo.

1. Chi phí Codespaces tính vào hạn mức Codespaces của **tài khoản GitHub của bạn**, không phải của HiTechCloud. Dừng hoặc xoá Codespace khi dùng xong.
2. Chạy lại cài đặt: `bash .devcontainer/scripts/setup.sh`; xem tiến trình: `tail -f /var/tmp/hc-demo/setup.log`.
3. Thông tin đăng nhập chỉ dành cho Codespace của bạn; đừng dùng cấu hình này cho máy chủ thật. Cài đặt thật xem https://panel.hitechcloud.vn/docs/ .

## Giấy phép

Bản build dùng theo [Giấy phép nhị phân HiTechCloud Panel](LICENSE).

---

## English

This repository serves two ways to try HiTechCloud Panel. It holds **no panel source code**: only the static build of the interface (minified, no source maps) and a Codespaces configuration that installs the panel from its signed public release.

1. **Browser demo**: https://demo.panel.hitechcloud.vn (user panel `/user/en/`, admin panel `/admin/en/`, sign in with `demo` / `demo`). Simulated data; nothing leaves your browser and **Reset demo** clears your changes.
2. **GitHub Codespaces**: the button above. The Codespace (4 cores, 8 GB RAM minimum) boots an Ubuntu 24.04 systemd container with Docker in Docker, downloads the newest `panel-v*` release, verifies its signature and checksums and installs it; the terminal prints both URLs (ports 2083 and 2087) and the demo sign-in. Codespaces usage is billed to **your own GitHub account's** Codespaces quota, not to HiTechCloud.

The packages are licensed under the [HiTechCloud Panel Binary License](LICENSE).
