# 📘 HƯỚNG DẪN CÀI ĐẶT (Installation Guide)

Tài liệu này giúp bạn thiết lập **GDMount** để biến 2TB Google Drive thành ổ đĩa cục bộ trên Windows chỉ trong 3 bước đơn giản.

---

## 🛠️ Chuẩn bị trước khi cài đặt

- Máy tính chạy **Windows 10** hoặc **Windows 11**.
- Đã đăng nhập tài khoản Google có gói **2TB (Gemini Pro/Google One)** trên trình duyệt mặc định.
- Kết nối internet ổn định.

---

## 🧰 Các thành phần sẽ được cài đặt (What to install)

Dự án này sử dụng 02 công cụ chính để hoạt động. Script `setup.ps1` sẽ tự động tải chúng cho bạn:
1.  **WinFSP (Windows File System Proxy)**: Một trình điều khiển hệ thống (Driver) giúp Windows nhận diện Google Drive như một ổ đĩa thực.
2.  **Rclone**: "Trái tim" của hệ thống, chịu trách nhiệm kết nối và đồng bộ dữ liệu với Google.

---

## 🚀 Quy trình 3 bước thực hiện chi tiết

### Bước 1: Cài đặt và Đăng nhập (Setup & Login)

> [!IMPORTANT]
> **Quyền Administrator**: Để cài đặt Driver WinFSP, bạn **CẦN** chạy bước này với tư cách quản trị viên.

1.  Mở thư mục `d:\odia\scripts`.
2.  Chuột phải vào file `setup.ps1` -> Chọn **Run with PowerShell**.
3.  **Cài đặt WinFSP**: Nếu máy chưa có, cửa sổ cài đặt WinFSP sẽ hiện lên. Bạn chỉ cần nhấn **Next** và **Install**.
4.  **Quy trình Đăng nhập (Login)**:
    -   Màn hình console sẽ hiện: `If your browser doesn't open automatically go to the following link...`
    -   Trình duyệt web của bạn sẽ tự động mở trang đăng nhập Google.
    -   **Chọn tài khoản**: Chọn email có 2TB Gemini Pro của bạn.
    -   **Xác nhận**: Nhấn **Allow** (Cho phép) để cấp quyền.
    -   **Hoàn tất**: Khi trình duyệt hiện chữ **Success!**, hãy quay lại cửa sổ PowerShell. Bạn sẽ thấy thông báo cấu hình thành công.

### Bước 2: Mount ổ đĩa (Mở ổ đĩa lên)

> [!CAUTION]
> **KHÔNG dùng quyền Administrator**: Để ổ đĩa hiện ra trong File Explorer (My Computer), bạn phải chạy bước này với quyền người dùng **BÌNH THƯỜNG**.

1. Chuột phải vào file `mount.ps1` -> Chọn **Run with PowerShell**.
2. Một cửa sổ đen sẽ hiện lên và giữ nguyên đó (đừng tắt nó đi).
3. Mở **This PC**, bạn sẽ thấy ổ đĩa **Z: (GeminiCloud)** xuất hiện.

### Bước 3: Chạy ẩn (Tùy chọn)

Nếu bạn không muốn thấy cửa sổ đen khi đang dùng:
1. Tắt cửa sổ PowerShell đang chạy mount đi.
2. Click đúp vào file **`mount_hidden.vbs`**.
3. Ổ đĩa sẽ tự động hiện lên sau 5-10 giây mà không có cửa sổ nào phiền nhiễu.

---

## 📝 Sơ đồ hoạt động

```mermaid
graph LR
    A[Google Drive 2TB] <--> B(Rclone Engine)
    B <--> C{WinFSP Driver}
    C <--> D[Ổ đĩa Z: cục bộ]
```

---

## ❓ Các câu hỏi thường gặp (FAQ)

**Q: Tại sao tôi chạy mount.ps1 mà không thấy ổ đĩa?**
A: Có thể bạn đang chạy dưới quyền Administrator. Hãy tắt đi và chọn "Run with PowerShell" bình thường.

**Q: Làm sao để ổ đĩa tự hiện khi bật máy?**
A: Xem hướng dẫn tại [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md).

**Q: Tốc độ copy file có nhanh không?**
A: Tốc độ phụ thuộc vào đường truyền Internet của bạn. Tôi đã cấu hình Cache 50GB để giúp bạn xem video/mở file mượt mà nhất.

---
*Trân trọng, Antigravity - Kiến trúc sư hệ thống của bạn.*
