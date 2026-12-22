---
name: tai-file-tho-gui
description: Tải link Google Drive thợ gửi về ổ LV copfile bằng rclone (báo iMessage khi xong), giải nén .zip/.rar/.7z + kiểm tra đủ file/CRC, xoá file nén, rồi đổi tên thư mục theo mẫu "dd.mm | CD + CR". Dùng khi người dùng gửi link Drive hoặc nhắn "xong" sau khi tải.
---

# Tải file thợ gửi – tải, giải nén, kiểm tra, đổi tên (LV Team)

Trả lời tiếng Việt. Làm gọn, tiết kiệm token, không hỏi lại, không làm thêm việc khác. Người dùng RẤT SỢ MẤT FILE.

## Chuẩn bị (máy Mac của người dùng)
- Thư mục script: `~/Downloads/Tai Drive/` (các file trong `scripts/`). Cần `config.sh` (copy từ `config.example.sh`, điền giá trị thật — không bao giờ đưa lên GitHub).
- Quyền: thư mục `Tai Drive` và `/Volumes/LV copfile/LV MEDIA 2026` (device_request_folder_access); computer use Finder (full) + Terminal (click). Quyền computer use hết hạn sau 2 giờ không dùng → xin lại. App Claude trên Mac đóng/máy ngủ → mất kết nối: báo người dùng mở app + mở lại cuộc trò chuyện.
- Claude KHÔNG gõ được trong Terminal; shell của Claude không vào được Google Drive → mọi script chạy bằng: Finder → chọn file `.command` → menu Tệp › Mở (computer_app_menu). Mở thư mục: Đi › Tải về → chọn `Tai Drive` → Tệp › Mở. Hộp "Đi tới thư mục…" không bấm Enter được khi chạy nền → đừng dùng. Khi người dùng đang dùng Finder, menu Tệp › Mở tác động vào cửa sổ CỦA HỌ (kiểm bằng computer_app_menu list "Tệp": tên file trong menu phải là file mình định mở) → cách chắc hơn: mở Cửa sổ Finder mới, chuyển Xem › dưới dạng Danh sách, rồi bấm đúp (computer_app_click count=2) vào dòng thư mục/file.
- Dừng một script đang chạy: bấm nút đóng (đỏ) của cửa sổ Terminal → "Chấm dứt".
- Lần đầu / khi Google đòi đăng nhập lại (~7 ngày, OAuth client chế độ Testing): chạy `1. Cai dat rclone (chay 1 lan).command`, người dùng bấm Cho phép (cảnh báo "chưa xác minh" → Nâng cao → Tiếp tục). Không dùng client mặc định của rclone (Google chặn 403 rate_limit_exceeded).

## A. Tải (khi người dùng gửi link Drive)
1. Ghi link vào `Tai Drive/link.txt` (device_bash). Link dạng `/drive/mobile/folders/ID` cũng được — nên ghi gọn `https://drive.google.com/drive/folders/ID`.
2. Người dùng bảo "trừ file X" (vd MOV) → ghi mẫu vào `Tai Drive/bo_qua.txt` (mỗi dòng 1 mẫu, vd `*.mov`, không phân biệt hoa/thường). Chỉ áp cho link đó: sau khi rclone đã khởi động thì làm rỗng file (`: > bo_qua.txt`) — rclone đọc bộ lọc lúc bắt đầu. Nếu lỡ tải trước khi có lọc: dừng, xoá các file đó + `*.partial`, chạy lại.
3. Chạy `3. Tai link (doc link.txt).command` qua Finder. Link thư mục → tải vào `FILE THỢ GỬI RAW/rclone/thu_muc_<8 ký tự ID>/` (nhiều link tải song song không lẫn nhau); link file → `rclone/`. Tự thử lại khi rớt mạng. Có thể chạy nhiều link cùng lúc (mỗi lần ghi link.txt rồi chạy; script đọc link lúc bắt đầu).
4. Xem cửa sổ Terminal (computer_app_screenshot), báo tên file, dung lượng, thời gian dự kiến rồi DỪNG. Không ngồi kiểm tra — script nhắn iMessage "✅ Tải xong" / "❌ Tải LỖI". Người dùng hỏi tiến độ → chụp lại cửa sổ Terminal. Đã đủ 100% mà không có tin nhắn → xem Terminal: lỗi "failed to find object after copy" (nguyên nhân thật: CÙNG MỘT LINK bị chạy 2 lần song song — vd bấm Tệp › Mở khi Finder còn đang chọn file 3; script giờ có khoá chống chạy trùng, nhưng luôn chụp lại Finder xem đúng file đã được chọn trước khi bấm Mở) khiến rclone tự tải lại (lần 2/20) và không gửi tin. Nếu file đã đủ dung lượng (không còn .partial) → đóng cửa sổ đó (Chấm dứt) để nó không ghi đè, rồi giải nén bình thường (unar kiểm CRC).

## B. Giải nén + kiểm tra (khi người dùng nhắn "xong")
5. Kiểm tra file nén đã đủ dung lượng (không còn `.partial`).
6. Ghi đường dẫn file nén cần giải (đường dẫn trên Mac, `/Volumes/...`) vào `Tai Drive/giai_nen.txt` (bắt buộc khi có nhiều file nén — rclone giữ ngày gốc nên "mới nhất" có thể sai). Chạy `4. Giai nen va kiem tra.command` qua Finder (chạy trên Mac ~30–60 MB/s; KHÔNG giải nén bằng device_bash — chậm, tiến trình nền bị dừng). Xong thì làm rỗng `giai_nen.txt`.
   - .zip → `giai_nen_kiem_tra.py` (CRC kiểm khi đọc, sửa tên tiếng Việt cp437→UTF-8, NFC).
   - .rar/.7z → `giai_nen_rar.py` + `unar`/`lsar` (tự `brew install unar`). KHÔNG dùng 7zz của Homebrew (không đọc RAR, báo "Unsupported Method" và tạo file rỗng).
   - Luôn giải nén vào THƯ MỤC RIÊNG (có 1 thư mục bọc → dùng nó; không có → tạo thư mục tên file nén); bỏ `__MACOSX`/`._*`; so tên + dung lượng + số file; ghi `ket_qua_kiem_tra_<tên>.json` trong FILE THỢ GỬI RAW; nhắn iMessage.
   - ~20 GB mất 5–10 phút; chờ bằng `sleep` ≤175 s rồi đọc json.
7. Chỉ báo "sai dung luong" (không lỗi CRC) → đo lại dung lượng tất cả + tính lại CRC các file đó từ đĩa (từng gặp: đo lúc ổ còn ghi).
8. KHÔNG so dung lượng file nén với thư mục. Khớp hết (bad rỗng, ok = số file = disk_files, exit 0) → xoá file nén (xin quyền xoá LV MEDIA 2026, 1 lần/phiên) và thư mục `thu_muc_*` rỗng. Lệch → giữ file nén, báo file nào lỗi. Chuyển file json vào `rclone/`.

## C. Đổi tên thư mục vừa giải nén
9. Tìm tên cặp đôi (ngày lấy từ tên file nén: `261212` / `191226` = 12.12 / 19.12, `LV.29.11.26` = 29.11, `2026-12-19 …` = 19.12):
   - So tiền tố + tên file (HIE_, PIG, NVD, KLV…) với thư mục cặp đôi trong `LV MEDIA 2026/Tháng NN/`. Trùng phần lớn → dùng đúng tên đó.
   - Tên file nén ghi rõ tên (vd `2026-12-19 Thanh Hiền - Hoàng Nhã (KLV)`) → dùng, đổi " - " thành " + ".
   - Không có → đọc chữ trong ảnh: `sheet.py <thư mục> <ra.jpg> 30` (lấy ảnh xem trước nhúng trong RAW, ghép 30 ảnh rải đều), device_stage_files rồi Read. Tìm backdrop "Lễ Tân Hôn / Lễ Vu Quy", cổng cưới, bảng tên. Thêm cách đọc trong skill `doi-ten-file`.
10. Đổi tên (mv) thành `dd.mm | Tên CD + Tên CR`, giữ "(KLV)" nếu có. Ghi nhật ký `tên cũ<TAB>tên mới` vào file nhật ký tháng trong `LV MEDIA 2026/`.
11. Cùng một đám có 2 máy gửi riêng (người dùng nói "máy 1 / máy 2"): trong thư mục cặp đôi đặt `Raw 1 (n)` và `Raw 2 (n)` (n = số file RAW, không tính xmp/acr). Cách làm: đổi tên thư mục máy 1 thành `Raw 1 (n)` → tạo thư mục cặp đôi → chuyển vào; máy 2 giải nén xong đổi tên `Raw 2 (n)` và chuyển vào. Chỉ đổi tên / chuyển cả thư mục, không chuyển từng file. Thư mục người dùng tự thêm bên trong (vd `_xmp cu …`) → giữ nguyên.
12. KHÔNG gộp vào thư mục Tháng, chỉ báo số ảnh trùng / mới nếu có.
13. Chụp màn hình: chạy `5. Mo thu muc ….command` (nội dung `open "<FILE THỢ GỬI RAW>"`) hoặc dùng cửa sổ có sẵn; Finder trên ổ ngoài không tự làm mới → bấm chế độ xem danh sách. computer_app_screenshot → chép ảnh vào outputs → SendUserFile.

## Báo cáo
Ngắn gọn: số file / kiểm tra đạt hay lỗi / đã xoá file nén / tên mới (và nguồn tên: thư mục có sẵn, tên file nén hay backdrop) / ảnh chụp màn hình. Không kể lại từng bước. Lỗi do công cụ (vd iMessage ❌ lần chạy hỏng) → giải thích ngắn, nói rõ file gốc không mất.
