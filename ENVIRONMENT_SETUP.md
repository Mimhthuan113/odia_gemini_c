# 🛠️ Thiết lập môi trường (Environment Setup)

Tài liệu này hướng dẫn chi tiết cách thiết lập môi trường để phát triển hoặc chạy dự án **GDMount** trên Windows.

## 📋 Điều kiện cần (Prerequisites)

### 1. Hệ điều hành
- Windows 10 (Phiên bản 1809 trở lên) hoặc Windows 11.
- Hỗ trợ PowerShell 5.1 (nếu dùng PowerShell Core 7 càng tốt).

### 2. Quyền quản trị (Administrator Privileges)
- Để cài đặt **WinFSP** và quản lý driver, bạn cần chạy terminal với quyền Administrator.

### 3. Công cụ quản lý package (Winget)
Dự án sử dụng `winget` để cài đặt tự động các dependency. Nếu máy bạn chưa có, vui lòng tải từ [App Installer](https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NSNS).

## 🚀 Các bước cài đặt

### Bước 1: Sao chép mã nguồn
```powershell
git clone https://github.com/odia/gdmount.git
cd d:\odia
```

### Bước 2: Chạy script Setup
Chạy lệnh sau để hệ thống tự động tải Rclone và cài đặt WinFSP:
```powershell
.\scripts\setup.ps1
```

### Bước 3: Xác thực tài khoản Google
Trong quá trình chạy `setup.ps1`, một cửa sổ trình duyệt sẽ hiện ra. Bạn cần:
1. Đăng nhập vào tài khoản Google có dung lượng 2TB Gemini Pro.
2. Nhấn **Allow** để cấp quyền cho Rclone.
3. Khi trình duyệt báo "Success", hãy quay lại cửa sổ terminal.

## 🧪 Kiểm tra sau cài đặt
Sau khi hoàn tất, hãy chạy lệnh sau để kiểm tra xem rclone đã nhận diện được remote chưa:
```powershell
.\bin\rclone.exe --config .\config\rclone.conf listremotes
```
Kết quả trả về phải có: `gdrive:`.

## 🆘 Xử lý sự cố (Troubleshooting)

- **Lỗi 'Script execution disabled'**: Nếu bạn gặp lỗi này, hãy chạy lệnh sau để cho phép script PowerShell chạy trên máy:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```
- **Lỗi 'WinFSP installation failed'**: Hãy thử tải trực tiếp tại [winfsp.dev](https://winfsp.dev/) và cài đặt thủ công.
