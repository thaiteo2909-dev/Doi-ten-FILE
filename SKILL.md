---
name: doi-ten-file
description: Đổi tên và sắp xếp thư mục ảnh cưới LV Team theo mẫu "dd.mm | CD + CR", đọc tên cặp đôi từ ảnh/raw, chia Raw/Done/Khác. Dùng khi người dùng nhờ đổi tên hoặc sắp xếp thư mục tháng.
---

# Đổi tên FILE – sắp xếp thư mục ảnh cưới (LV Team)

Trả lời bằng tiếng Việt. Người dùng muốn làm luôn, hạn chế hỏi lại, và RẤT SỢ MẤT FILE.

## Bước 1 – Mở thư mục tháng
- Thư mục thường ở `/Volumes/LV copfile/LV MEDIA 2026/Tháng NN/`. Nếu chưa có quyền, xin quyền đúng thư mục đó hoặc nhờ người dùng bấm "Thêm thư mục".
- Khảo sát mỗi thư mục cặp đôi: đếm file theo đuôi và theo tiền tố máy (vd TLV, QIN, ROU_, HIE_, KLV, PIG, DSC, TMH_…) trong từng thư mục con. Tiền tố tên file ≈ 1 máy ảnh.

## Bước 2 – Tìm tên cô dâu (CD), chú rể (CR)
- KHÔNG chỉ dựa vào tên file/thư mục. Phải ĐỌC CHỮ TRONG ẢNH: backdrop, bảng chào mừng, cổng cưới, bảng "Lễ vu quy / Lễ tân hôn", màn hình sân khấu, bánh cưới, thiệp, sơ đồ chỗ ngồi.
- Cách xem: tạo contact sheet ~35 ảnh rải đều mỗi thư mục (Pillow trên máy người dùng), gửi về rồi xem; ảnh nào có bảng tên thì phóng to ảnh gốc để đọc chính xác dấu tiếng Việt.
- Thư mục KHÔNG có JPG: tự đọc ảnh xem trước nằm trong file raw rồi tự đổi tên, không hỏi lại. Cách lấy: đọc ~4MB đầu file .ARW/.NEF, tìm các đoạn bắt đầu bằng `FF D8 FF`, mở bằng Pillow, lấy ảnh rộng nhất.
- Đọc kỹ, không bỏ sót: nếu lượt đầu không thấy tên, xem dày hơn (1/4 số ảnh) ở đoạn ban ngày/làm lễ/đón khách.
- Tiệc kiểu Tây thường không có bảng tên: đối chiếu tên trên sơ đồ chỗ ngồi và chữ lồng với các đám gần ngày (cùng một cặp có thể có lễ vu quy và tiệc ở 2 ngày khác nhau).
- Nếu thật sự không tìm được: đặt tạm `dd.mm | Chưa rõ tên - <mô tả ngắn>` và hỏi người dùng.
- Cùng một cặp ở nhiều ngày → dùng cùng một cách viết tên.

## Bước 3 – Đặt tên thư mục
- Mẫu: `dd.mm | Tên CD + Tên CR` (vd `28.11 | Minh Hoa + Thái Minh`). CD trước, CR sau.
- Ngày luôn 2 chữ số (07.11, không phải 7.11) để Finder xếp đúng thứ tự thời gian.
- Thay "&" hoặc "-" giữa 2 tên bằng " + ". Bỏ dấu cách thừa ở cuối tên.
- Giữ hậu tố "(KLV)" nếu thư mục gốc có.
- Ngày lấy theo tên thư mục gốc; nếu backdrop ghi ngày khác thì giữ ngày gốc và báo người dùng.

## Bước 4 – Sắp xếp bên trong (chỉ thư mục CÓ raw)
- Thư mục không có raw (.arw/.nef/.cr3/.raf/.dng) → giữ nguyên bên trong.
- **Raw**: 1 máy → `Raw (n)`; 2 máy → `Raw 1 (n)`, `Raw 2 (n)`. n = số file raw, KHÔNG tính xmp/acr. Raw + .xmp + .acr cùng tên để chung một thư mục, không để file lẻ ở ngoài.
- **Done**: ảnh hoàn thiện đã đóng logo (thường là thư mục con trong cùng tên LVTEAM / LVTEAM 1 / LVTEAM 2 / LV TEAM). 1 máy → `Done`; 2 máy → `Done/LVTEAM 1`, `Done/LVTEAM 2`, đánh số KHỚP với Raw 1 / Raw 2 (so số lượng và tiền tố máy).
- **Khác**: JPG phụ còn lại (bản xuất chưa logo ở thư mục LVTEAM bên ngoài, fix, MagiMir, DEMO, SNP, "File lọc không xài"…).
- File raw trùng tên nhưng khác nội dung (đồng hồ số file quay vòng) → giữ thư mục con bên trong Raw để không ghi đè.

## Bước 5 – Cách làm an toàn (bắt buộc)
- ĐỔI TÊN THƯ MỤC có sẵn thay vì chuyển từng file. Kỹ thuật:
  1. Đổi tên thư mục cặp đôi cũ thành tên tạm.
  2. Tạo thư mục cặp đôi mới.
  3. Đổi tên các thư mục con: thư mục chứa raw → `Raw …`, thư mục logo → `Done` (hoặc Done/LVTEAM 1, 2), phần còn lại → `Khác`.
  4. Nếu raw nằm ngay trong thư mục cũ: chuyển các thư mục con ra trước, rồi đổi tên chính thư mục cũ thành `Raw (n)`.
- Chỉ chuyển từng file khi bắt buộc (vd 1 tấm raw lạc máy) và nói rõ với người dùng.
- KHÔNG xoá gì, kể cả thư mục rỗng; không xin quyền xoá trừ khi người dùng yêu cầu.
- macOS không phân biệt hoa/thường: "done" và "Done" là một — đổi tên qua tên tạm.
- Chạy thử (in kế hoạch) trước, rồi mới làm thật. Ghi nhật ký `tên cũ<TAB>tên mới` vào file .tsv trong `LV MEDIA 2026/` để có thể trả lại như cũ.
- Sau khi làm: kiểm tra lại mỗi Raw có đủ raw/xmp/acr, không còn file lẻ ở ngoài, số file khớp.

## Bước 6 – Báo cáo
- Gửi bảng: Tên mới | Raw (số file) | Done.
- Liệt kê điểm cần người dùng kiểm tra: tên đọc chưa chắc, ngày lệch với backdrop, ảnh của bộ khác bị lẫn, thư mục chưa rõ tên.
- Nêu tên file nhật ký. Không liệt kê từng bước đã làm.
