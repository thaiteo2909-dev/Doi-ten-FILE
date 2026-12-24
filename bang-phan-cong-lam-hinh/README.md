# Bảng phân công làm hình

Skill cho Claude: đọc file lịch LV MEDIA (.xlsx) và tạo tab phân công làm hình của tháng trên Google Sheets, có người làm, ô tích file đã tải / đã xong, lưu ý ảnh, link album và tự tính lương. Nội dung đầy đủ: [SKILL.md](SKILL.md).

## Cài skill vào Claude
1. Tải repo về (nút xanh **Code** → **Download ZIP**), giải nén.
2. Trong thư mục `bang-phan-cong-lam-hinh`, copy `config.example.md` thành `config.md` và điền giá trị thật. **Không đưa `config.md` lên GitHub.**
3. Nén thư mục `bang-phan-cong-lam-hinh` thành `.zip` rồi tải lên phần Skills của Claude. Với Claude Code: chép thư mục vào `~/.claude/skills/`.

## Cách dùng
Đầu tháng gửi file lịch cho Claude và nhắn, ví dụ: "làm bảng phân công tháng 2". Trong tháng có thể nhắn: "cập nhật file đã tải", "lấy link album cho các đám đã xong".
