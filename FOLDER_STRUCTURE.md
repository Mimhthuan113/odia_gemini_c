# 📂 Cấu trúc thư mục (Folder Structure)

Dự án GDMount tuân thủ cấu trúc thư mục gọn gàng, tách biệt giữa file thực thi (binaries), mã nguồn (scripts) và cấu hình (configs).

## 🗂️ Sơ đồ tổng quát

```text
/odia
├── bin/                    # Chứa các file thực thi nhị phân
│   └── rclone.exe         # Binary chính của rclone cho Windows
├── config/                 # Chứa cấu hình bảo mật
│   └── rclone.conf        # File chứa token và cấu hình remote (đã được obfuscated)
├── scripts/                # Mã nguồn điều khiển (PowerShell)
│   ├── setup.ps1          # Script cài đặt driver và tạo remote
│   └── mount.ps1          # Script cấu hình tham số VFS và thực hiện mount
├── logs/                   # Nhật ký hoạt động của hệ thống
│   └── rclone.log         # Log chi tiết khi có lỗi mount (nếu cấu hình)
├── temp_cache/             # Thư mục tạm cho VFS Cache (tự động tạo)
├── README.md               # Hướng dẫn sử dụng tổng quát
├── ARCHITECTURE.md         # Tài liệu thiết kế hệ thống
├── FOLDER_STRUCTURE.md      # Tài liệu này
└── .editorconfig           # Quy tắc định dạng file
```

## 📝 Chi tiết thư mục

### `bin/`
Thư mục này chứa file `rclone.exe`. Chúng tôi không cài đặt rclone vào hệ thống (`Program Files`) để đảm bảo dự án có tính "Portable" (có thể copy cả thư mục đi nơi khác mà vẫn chạy được).

### `config/`
Đây là khu vực quan trọng nhất. File `rclone.conf` lưu trữ thông tin xác thực. **Tuyệt đối không đẩy file này lên Git** (đã được thêm vào `.gitignore`).

### `scripts/`
- **setup.ps1**: Sử dụng `winget` để tự động hóa việc cài đặt dependency (WinFSP).
- **mount.ps1**: Chứa các tham số tối ưu hóa (`--vfs-cache-mode full`). Bạn có thể thay đổi ký tự ổ đĩa (ví dụ: `Z:` thành `D:`) tại đây.

### `temp_cache/`
Khi bạn mở một file dung lượng lớn (ví dụ phim 4K), Rclone sẽ tải các chunk dữ liệu về đây trước khi nạp vào phần mềm xem phim. Thư mục này sẽ tự động được dọn dẹp theo thời gian (`--vfs-cache-max-age`).
