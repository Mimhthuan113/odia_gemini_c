# 📖 Tham chiếu API (API Reference)

Mặc dù dự án GDMount là một gói công cụ CLI, chúng tôi cung cấp các tham số API và các tập lệnh (Scripts) có thể được gọi từ các ứng dụng khác.

## 📡 Google Drive API (Internal)
Dự án sử dụng Google Drive API v3. Mọi truy vấn từ rclone đều tuân thủ các quy tắc của Google:
- **Tên tham chiếu**: `gdrive:`
- **Phạm vi quyền**: `drive` (Toàn quyền đọc/ghi file trên Google Drive).

## 🎛️ Scripts API (PowerShell)

### 1. `setup.ps1`
Sử dụng cho cài đặt lần đầu hoặc thiết lập lại hệ thống.
- **Tham số**: Hiện tại chưa hỗ trợ tham số đầu vào. Mọi thay đổi cần thực hiện trực tiếp trong code.
- **Kết quả**: Tạo file `config/rclone.conf` và cài đặt Driver.

### 2. `mount.ps1`
Tập lệnh chính để thực hiện ánh xạ ổ đĩa.
- **Biến cấu hình nội bộ**:
  - `$DRIVE_LETTER`: Ký tự ổ đĩa muốn mount (Mặc định: `Z:`).
  - `$CACHE_DIR`: Thư mục lưu trữ bộ nhớ đệm (Mặc định: `.\temp_cache`).

## 🛠️ Lệnh Rclone hữu ích
Bạn có thể gọi trực tiếp rclone từ thư mục `bin\` để thực hiện các tác vụ nâng cao:

### Kiểm tra dung lượng còn lại
```powershell
.\bin\rclone.exe about gdrive: --config .\config\rclone.conf
```

### Đồng bộ nhanh 1 thư mục (Sync)
```powershell
.\bin\rclone.exe sync d:\local_folder gdrive:\cloud_folder --config .\config\rclone.conf --progress
```

### Xóa Cache của VFS
Nếu bạn gặp vấn đề về đồng bộ, hãy xóa thư mục `temp_cache` hoặc chạy lệnh:
```powershell
.\bin\rclone.exe vfs/forget --config .\config\rclone.conf
```
