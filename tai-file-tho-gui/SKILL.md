---
name: tai-file-tho-gui
description: Tải link Google Drive thợ gửi về ổ LV copfile bằng rclone (báo iMessage khi xong), giải nén + kiểm tra đủ file/CRC, xoá zip, rồi đổi tên thư mục theo mẫu "dd.mm | CD + CR". Dùng khi người dùng gửi link Drive hoặc nhắn "xong" sau khi tải.
---

# Tải file thợ gửi – tải, giải nén, kiểm tra, đổi tên (LV Team)

Trả lời tiếng Việt. Làm gọn, tiết kiệm token, không hỏi lại, không làm thêm việc khác. Người dùng RẤT SỢ MẤT FILE.

## Chuẩn bị (máy Mac của người dùng)
- Thư mục script: `~/Downloads/Tai Drive/` (các file trong `scripts/` của skill này). Cần `config.sh` (copy từ `config.example.sh`, điền giá trị thật — không bao giờ đưa lên GitHub).
- Quyền cần: thư mục `Tai Drive` và `/Volumes/LV copfile/LV MEDIA 2026` (device_request_folder_access); computer use cho Finder (full) + Terminal (click). Quyền computer use hết hạn sau 2 giờ không dùng → xin lại.
- Claude KHÔNG gõ được trong Terminal và shell của Claude không vào được Google Drive → mọi script chạy bằng cách: Finder → chọn file `.command` → menu Tệp › Mở (computer_app_menu). Mở thư mục: Đi › Tải về, chọn `Tai Drive`, Tệp › Mở.
- Lần đầu / khi Google đòi đăng nhập lại (~7 ngày, do OAuth client ở chế độ Testing): chạy `1. Cai dat rclone (chay 1 lan).command`, người dùng bấm Cho phép trên trang Google (cảnh báo "chưa xác minh" → Nâng cao → Tiếp tục). Không dùng client mặc định của rclone (Google chặn 403 rate_limit_exceeded).

## A. Tải (khi người dùng gửi link Drive)
1. Ghi link vào `Tai Drive/link.txt` (device_bash).
2. Chạy `3. Tai link (doc link.txt).command` qua Finder. Tự nhận link thư mục (`/folders/`) hay link file (`/file/d/`), tải vào `FILE THỢ GỬI RAW/rclone/`, tự thử lại khi rớt mạng.
3. Báo người dùng tên file, dung lượng, thời gian dự kiến (xem cửa sổ Terminal bằng computer_app_screenshot) rồi DỪNG. Không ngồi kiểm tra — script tự nhắn iMessage "✅ Tải xong" / "❌ Tải LỖI". Người dùng nhắn "xong" thì làm tiếp.

## B. Giải nén + kiểm tra (khi người dùng nhắn "xong")
4. Kiểm tra zip đã đủ dung lượng trong `rclone/` (device_bash ls).
5. Chạy `4. Giai nen va kiem tra.command` qua Finder (chạy trên Mac ~60 MB/s; KHÔNG giải nén bằng device_bash — chỉ ~4 MB/s và tiến trình nền bị dừng). Script `giai_nen_kiem_tra.py`:
   - lấy file nén mới nhất (.zip/.rar/.7z). .zip → `giai_nen_kiem_tra.py`; .rar/.7z → `giai_nen_rar.py` + `unar`/`lsar` (tự `brew install unar`; KHÔNG dùng 7zz của Homebrew — không đọc được RAR); giải nén vào THƯ MỤC RIÊNG (zip có 1 thư mục bọc → dùng thư mục đó; không có → tạo thư mục tên zip); bỏ `__MACOSX`/`._*`; sửa tên tiếng Việt (cp437→UTF-8, NFC);
   - CRC kiểm khi đọc, so tên + dung lượng + số file; ghi `ket_qua_kiem_tra_<zip>.json` trong FILE THỢ GỬI RAW; nhắn iMessage.
   - ~20 GB mất ~6 phút; chờ bằng `sleep` ≤175 s mỗi lần rồi đọc file json.
6. Nếu chỉ báo "sai dung luong" (không lỗi CRC): đo lại dung lượng tất cả + tính lại CRC các file đó từ đĩa (từng gặp: đo lúc ổ còn ghi).
7. KHÔNG so dung lượng zip với thư mục. Khớp hết (bad rỗng, ok = số file zip = disk_files) → xoá zip (xin quyền xoá LV MEDIA 2026, 1 lần/phiên). Lệch → giữ zip, báo file nào lỗi. Dọn file json/`__MACOSX` vào `rclone/`, không xoá.

## C. Đổi tên thư mục vừa giải nén
8. Tìm tên cặp đôi:
   - So tiền tố tên file (HIE_, PIG, TLV…) và danh sách tên file với các thư mục cặp đôi trong `LV MEDIA 2026/Tháng NN/` (ngày gần với tên zip, vd `261212` = 12.12.2026, `LV.29.11.26` = 29.11). Trùng phần lớn → dùng đúng tên thư mục đó.
   - Không có sẵn → đọc chữ trong ảnh / ảnh xem trước trong RAW theo skill `doi-ten-file`.
9. Đổi tên (mv, không chuyển từng file) thành `dd.mm | Tên CD + Tên CR`, giữ hậu tố "(KLV)" nếu thư mục có sẵn có. Ghi nhật ký `tên cũ<TAB>tên mới` vào file nhật ký tháng trong `LV MEDIA 2026/`.
10. KHÔNG gộp vào thư mục Tháng, chỉ báo số ảnh trùng / ảnh mới.
11. Chụp màn hình Finder (computer_app_screenshot cửa sổ FILE THỢ GỬI RAW; Finder trên ổ ngoài không tự làm mới → bấm chế độ xem danh sách để làm mới), chép ảnh vào outputs và gửi bằng SendUserFile.

## Báo cáo
Ngắn gọn: số file / kiểm tra đạt hay lỗi / đã xoá zip / tên mới / số ảnh trùng – mới so với Tháng NN / ảnh chụp màn hình. Không kể lại từng bước.
