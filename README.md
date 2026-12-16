# Đổi tên FILE

Skill cho Claude: đổi tên và sắp xếp thư mục ảnh cưới theo mẫu `dd.mm | Tên cô dâu + Tên chú rể`, tự đọc tên cặp đôi từ ảnh (kể cả file raw), rồi chia thư mục thành **Raw / Done / Khác**. Nội dung đầy đủ nằm trong [SKILL.md](SKILL.md).

## Cách tải về
1. Bấm nút xanh **Code** ở trên → **Download ZIP**.
2. Giải nén, bạn sẽ có thư mục chứa file `SKILL.md`.

Hoặc tải riêng file: mở [SKILL.md](SKILL.md) → bấm nút **Download raw file** (biểu tượng mũi tên tải xuống).

## Cách cài vào Claude
1. Tạo một thư mục tên `doi-ten-file`, bỏ file `SKILL.md` vào trong.
2. Nén thư mục đó thành file `.zip`.
3. Trong Claude, mở phần cài đặt Skills và chọn tải skill lên (upload), chọn file `.zip` vừa nén.

Với Claude Code: chép thư mục `doi-ten-file` vào `~/.claude/skills/`.

## Cách dùng
Nhắn cho Claude, ví dụ: "sắp xếp thư mục Tháng 1" hoặc "đổi tên các thư mục ảnh cưới tháng này".

## Lưu ý an toàn
Skill chỉ **đổi tên thư mục**, hạn chế chuyển file, **không xoá** gì, và ghi nhật ký tên cũ → tên mới để có thể trả lại như cũ.
