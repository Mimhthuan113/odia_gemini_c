# 🗺️ Tổng quan mã nguồn (Codebase Overview)

Tài liệu này cung cấp một cái nhìn tổng thể về cách hoạt động của mã nguồn dự án **GDMount**.

## 🎯 Mục đích của Codebase
Dự án được xây dựng dưới dạng "Wrapper" cho công cụ **Rclone**, nhằm đơn giản hóa việc mount Google Drive trên nền tảng Windows cho những người dùng không muốn thao tác quá nhiều với dòng lệnh phức tạp.

## 🧱 Các Module chính

### 1. Module Cài đặt (Setup Module)
- **File chính**: `scripts/setup.ps1`
- **Chức năng**:
  - Tải binary rclone (`rclone.exe`) vào thư mục `bin\`.
  - Kiểm tra và cài đặt driver WinFSP qua `winget`.
  - Khởi tạo file cấu hình `config/rclone.conf` với các tham số mặc định cho Google Drive.

### 2. Module Run-time (Mount Module)
- **File chính**: `scripts/mount.ps1`
- **Chức năng**:
  - Cấu hình các tham số **VFS (Virtual File System)** tối ưu cho trải nghiệm mượt mà trên Windows.
  - Chạy rclone ở chế độ ẩn (`--no-console --hidden`) để không gây phiền nhiễu cho người dùng.
  - Quản lý bộ nhớ đệm (Cache) để tăng tốc độ truy cập file lặp lại.

## 📡 Giao tiếp Ngoại vi (External APIs)
Dự án tương tác với **Google Drive API (v3)** thông qua rclone. Rclone tự động xử lý việc làm mới token (Token Refresh) và quản lý hạn ngạch (Quota).

## 🛡️ Bảo mật và Kiểm soát
- Dữ liệu cấu hình quan trọng (`rclone.conf`) được lưu trữ cục bộ và được rclone mã hóa ở mức cơ bản.
- Biến môi trường không được sử dụng trực tiếp để tránh rò rỉ thông tin qua log hệ thống.

## 🪵 Nhật ký và Theo dõi
Mọi lỗi phát sinh trong quá trình mount sẽ được ghi lại trong thư mục `logs/` (nếu người dùng kích hoạt tham số tương ứng).

---
*Tài liệu này được tạo bởi Antigravity (Architect).*
