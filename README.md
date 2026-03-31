# ☁️ GeminiCloud (GDMount)
> Biến 2TB Gemini Pro thành ổ đĩa cục bộ trên Windows mượt mà như ổ D:.

## 🌟 Giới thiệu
**GeminiCloud** là giải pháp mã nguồn mở giúp ánh xạ (mount) dung lượng lưu trữ Google Drive (đi kèm với gói Gemini Pro 2TB) trực tiếp vào File Explorer của Windows. Thay vì sử dụng ứng dụng Google Drive mặc định đôi khi gây nặng máy, GeminiCloud sử dụng **Rclone** và **WinFSP** để tối ưu hóa hiệu năng và khả năng truy cập file ngẫu nhiên.

## ✨ Tính năng chính
- **Mount trực tiếp**: Hiển thị dưới dạng ổ đĩa Z: (hoặc tùy chọn) trong "This PC".
- **VFS Cache Mode**: Hỗ trợ mở file trực tiếp, stream video 4K không lag nhờ cơ chế Smart Caching.
- **Tối ưu hóa băng thông**: Chỉ tải những phần file cần thiết khi đọc.
- **Background Mode**: Chạy ẩn, không gây vướng víu.

## 🏗️ Kiến trúc tổng quan
Dự án được xây dựng dựa trên 3 lớp:
1. **Google Drive API**: Lớp lưu trữ đám mây.
2. **Rclone Engine**: Trái tim điều khiển việc đồng bộ và caching.
3. **WinFSP (Windows File System Proxy)**: Cung cấp giao diện hệ thống tập tin cho Windows.

## 🚀 Cài đặt & Chạy project

### 1. Yêu cầu hệ thống
- Windows 10/11.
- Quyền Administrator (để cài đặt driver WinFSP).

### 2. Các bước thiết lập
1. Mở **PowerShell** (Run as Administrator).
2. Di chuyển vào thư mục dự án: `cd d:\odia`
3. Chạy script cài đặt:
   ```powershell
   .\scripts\setup.ps1
   ```
   *Lưu ý: Bạn sẽ được yêu cầu đăng nhập tài khoản Google qua trình duyệt để cấp quyền.*

### 3. Mount ổ đĩa
Sau khi setup xong, chạy lệnh sau để bắt đầu sử dụng:
```powershell
.\scripts\mount.ps1
```

## ⚙️ Cấu hình (Environment)
Mọi cấu hình được lưu tại: `d:\odia\config\rclone.conf`.

## 📁 Cấu trúc thư mục
Xem chi tiết tại [FOLDER_STRUCTURE.md](./FOLDER_STRUCTURE.md).

## 🤝 Hướng dẫn đóng góp
Vui lòng đọc [CONTRIBUTING.md](./CONTRIBUTING.md).

## 📜 Giấy phép
MIT License.

## 🗺️ Roadmap
- [ ] Hỗ trợ mã hóa file (Crypt Remote).
- [ ] Giao diện GUI đơn giản bằng Python/Tkinter.
- [ ] Hỗ trợ tự động mount khi khởi động Windows.
