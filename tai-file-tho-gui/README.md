# Tải file thợ gửi

Skill cho Claude: tải link Google Drive thợ gửi bằng rclone (nhắn iMessage khi xong), giải nén + kiểm tra đủ file và mã CRC, xoá zip, rồi đổi tên thư mục theo mẫu `dd.mm | Tên cô dâu + Tên chú rể`. Nội dung đầy đủ: [SKILL.md](SKILL.md). Phần đọc tên cặp đôi dùng chung với skill [`doi-ten-file`](../SKILL.md).

## Cài trên máy Mac
1. Chép các file trong `scripts/` vào `~/Downloads/Tai Drive/`.
2. Copy `config.example.sh` thành `config.sh` và điền: thư mục đích, Apple ID nhận iMessage, mã OAuth "Desktop app" tự tạo trên Google Cloud (bật Google Drive API), tài khoản Google. **Không đưa `config.sh` lên GitHub.**
3. Bấm đúp `1. Cai dat rclone (chay 1 lan).command`, đăng nhập Google và bấm Cho phép.
4. Bấm đúp `0. Thu gui tin nhan.command` để thử iMessage.
5. Cần `python3` + Pillow cho `sheet.py` (đọc ảnh xem trước trong RAW để tìm tên cặp đôi); `unar` tự cài khi gặp file .rar.

## Cài skill vào Claude
Nén thư mục `tai-file-tho-gui` (có `SKILL.md` bên trong) thành `.zip` rồi tải lên phần Skills của Claude. Với Claude Code: chép thư mục vào `~/.claude/skills/`.

## Cách dùng
Gửi link Drive cho Claude (có thể kèm "trừ file MOV") → chờ tin "✅ Tải xong" → nhắn "xong". Claude giải nén, kiểm tra, xoá file nén, đổi tên `dd.mm | CD + CR` và gửi ảnh chụp Finder.
