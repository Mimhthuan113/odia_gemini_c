# 📜 Quy ước lập trình (Coding Conventions)

Dự án GDMount được viết chủ yếu bằng **PowerShell**. Để đảm bảo codebase sạch sẽ và dễ bảo trì, chúng ta tuân thủ các quy tắc sau:

## 🏷️ Quy tắc đặt tên (Naming)

- **Biến (Variables)**: Luôn sử dụng `$UPPER_CASE_SNAKE_CASE` cho các hằng số hoặc config quan trọng (VD: `$RCLONE_BIN`). Sử dụng `$camelCase` cho các biến nội bộ.
- **Hàm (Functions)**: Luôn tuân thủ định dạng `Verb-Noun` (VD: `Mount-Drive`, `Install-WinFSP`).
- **File**: Tên file mô tả đúng chức năng, `lower-case-kebab-case.ps1`.

## ✍️ Phong cách viết code (Code Style - PowerShell)

### Sử dụng Linter
Dự án được khuyến nghị kiểm tra bởi `PSScriptAnalyzer`.

### Quotes
- Sử dụng dấu nháy kép `"` khi cần nội suy biến (Variable interpolation).
- Sử dụng dấu nháy đơn `'` cho các chuỗi tĩnh (Literal strings) để tối ưu hiệu năng.

### Error Handling
- Luôn kiểm tra sự tồn tại của file/thư mục trước khi thao tác (`Test-Path`).
- Sử dụng `try-catch` cho các thao tác mạo hiểm (VD: `winget install`).

## 📁 Định dạng file (.editorconfig)

Chúng ta sử dụng cấu hình chung:
- **Indent**: Space (4 spaces).
- **Charset**: UTF-8.
- **Trim trailing whitespace**: True.
- **Insert final newline**: True.

## 🛠️ Quy tắc Commit (Conventional Commits)

Chúng ta tuân theo chuẩn [Conventional Commits](https://www.conventionalcommits.org/):
- `feat`: Tính năng mới (VD: `feat: add support for encrypted remotes`).
- `fix`: Sửa lỗi (VD: `fix: handle drive letter already in use`).
- `docs`: Tài liệu (VD: `docs: update setup guide`).
- `refactor`: Tái cấu trúc (VD: `refactor: move mount parameters to config file`).
