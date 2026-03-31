# 🏗️ Architecture Design (GDMount)

## 🎯 Mục tiêu
Cung cấp một hệ thống mount file lưu trữ cloud vào hệ thống file cục bộ của Windows với hiệu năng cao, độ trễ thấp và tính ổn định tương đương với ổ cứng vật lý.

## 🧱 Các thành phần chính

### 1. Storage Backend (Google Drive API)
- Dữ liệu được lưu trữ trên hạ tầng của Google.
- Giao tiếp qua giao thức HTTPS (mặc định của rclone).
- Sử dụng OAuth 2.0 để xác thực quyền truy cập.

### 2. File System Engine (Rclone)
- **VFS (Virtual File System)**: Rclone tạo ra một lớp trừu tượng tương thích với hệ thống file của Windows.
- **Caching Layer**: Sử dụng `--vfs-cache-mode full` để lưu trữ tạm các file đang mở (reads) và các file đang ghi (writes) vào thư mục `.\temp_cache`. Điều này cho phép mở file bằng bất kỳ phần mềm nào mà không lo lỗi đồng bộ.

### 3. Windows Integration (WinFSP)
- **WinFSP (Windows File System Proxy)**: Đây là framework cho phép chạy mã người dùng (user-mode) để xử lý các yêu cầu hệ thống tập tin (I/O requests) từ nhân Windows (Windows Kernel).
- Rclone sử dụng WinFSP để nạp (mount) thư mục biểu diễn từ Cloud vào một ký tự ổ đĩa (Volume).

## 🔄 Flow hoạt động (Data Flow)

```mermaid
graph TD
    User([User in File Explorer]) -->|Read/Write File| WinFSP[WinFSP Driver]
    WinFSP -->|I/O Request| Rclone[Rclone Engine]
    Rclone -->|Check Cache| Cache[(Local VFS Cache)]
    Cache -- Not Found --> Cloud[Google Drive API]
    Cloud -- Data Chunks --> Rclone
    Rclone -- Updated Data --> Cache
    Rclone -->|Return I/O| WinFSP
    WinFSP --> User
```

## 🔒 Bảo mật
- Token truy cập được lưu trữ trong `config/rclone.conf`.
- Bản thân rclone hỗ trợ obfuscation cho file config để tránh đọc trộm mật khẩu/token đơn giản.
