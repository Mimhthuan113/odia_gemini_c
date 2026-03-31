# 🚀 Hướng dẫn triển khai (Deployment Guide)

Tài liệu này hướng dẫn cách triển khai hệ thống **GDMount** để chạy ổn định và lâu dài trên Windows.

## 📦 Triển khai cục bộ (Local Deployment)

### 1. Chuẩn bị thư mục project
Dự án được thiết kế để chạy trực tiếp từ thư mục `d:\odia`. Bạn có thể sao chép thư mục này sang máy tính khác, nhưng hãy đảm bảo rằng:
- File `config\rclone.conf` được sao chép đi kèm.
- Máy tính đích cũng đã cài đặt **WinFSP**.

### 2. Tự động chạy khi khởi động máy (Auto-start)
Chúng tôi khuyến nghị sử dụng **Task Scheduler** của Windows để mount tự động:
1. Mở **Task Scheduler**.
2. Chọn **Create Basic Task**.
3. Đặt tên: `GDMount Start`.
4. Trigger: **When I log on**.
5. Action: **Start a program**.
6. Program/script: `powershell.exe`.
7. Add arguments: `-WindowStyle Hidden -File "d:\odia\scripts\mount.ps1"`.
8. Finish.

## 🛠️ Cấu hình môi trường (Production)

### Tối ưu hóa bộ nhớ Cache
Dữ liệu cache mặc định được đặt tại `.\temp_cache`. Nếu bạn có ổ SSD tốc độ cao khác, hãy thay đổi đường dẫn trong `scripts\mount.ps1`:
```powershell
$CACHE_DIR = "F:\rclone_cache"
```

### Giới hạn băng thông (Bandwidth Limit)
Nếu bạn không muốn rclone chiếm toàn bộ băng thông, hãy thêm tham số sau vào lệnh mount trong `scripts\mount.ps1`:
```powershell
--bwlimit 10M
```

## 📊 Giám sát và Log (Monitoring)

### Kiểm tra log
Nhật ký hoạt động của rclone có thể được ghi lại bằng cách thêm tham số sau vào `scripts\mount.ps1`:
```powershell
--log-file ".\logs\rclone.log" --log-level INFO
```

### Kiểm tra trạng thái Mount
Nếu ổ đĩa `Z:` biến mất, hãy kiểm tra danh sách process đang chạy:
```powershell
Get-Process rclone
```

## 🔄 Quy trình cập nhật (Update)

1. **Dừng mount**: Tắt process rclone đang chạy.
2. **Cập nhật Binary**: Tải `rclone.exe` mới nhất từ [rclone.org](https://rclone.org/downloads/) và ghi đè vào thư mục `bin\`.
3. **Chạy lại mount**: Khởi động lại bằng `.\scripts\mount.ps1`.
