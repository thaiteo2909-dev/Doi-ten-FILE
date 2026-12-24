---
name: bang-phan-cong-lam-hinh
description: Tạo tab phân công làm hình theo tháng trên Google Sheets từ file lịch LV MEDIA (.xlsx). Dùng khi người dùng gửi bảng lịch đầu tháng, hoặc nhờ cập nhật file đã tải, trạng thái, link album.
---

# Bảng phân công làm hình hằng tháng (LV Team)

Trả lời tiếng Việt, ngắn gọn. Chỉ làm phần HÌNH ẢNH, bỏ hết phần video.

## Cấu hình
Đọc `config.md` cùng thư mục (mẫu: `config.example.md`). Thiếu file hoặc thiếu giá trị nào thì hỏi người dùng, không tự đoán. Các tên viết HOA dưới đây lấy từ file này. Không bao giờ đưa `config.md` lên GitHub.

## File đích
- Google Sheets: `SHEET_URL`. Mỗi tháng một tab: `Tháng 12`, `Tháng 1`, `Tháng 2`... Mở bằng trình duyệt trong app Claude (đã đăng nhập Google).
- Không sửa file lịch gốc. Không sửa tab của tháng khác.

## Đọc file lịch
- Mở .xlsx bằng openpyxl, lấy tab của tháng cần làm (T01...T12; có tab gõ nhầm chữ O như `TO5`). Dữ liệu từ dòng 4.
- Cột: B ngày, C khách, J combo, K thợ chụp, P note.
- Năm trong cột ngày hay gõ nhầm: lấy năm theo tiêu đề của tab.
- Bỏ các dòng CANCEL, chỉ có quay (không có chụp), hoặc đã dời sang tháng khác. Dòng DELAY thì giữ và ghi `(đang delay)` cạnh tên. Báo lại các dòng đã bỏ.

## Các cột của tab
| Cột | Nội dung |
|---|---|
| A Ngày chụp | ngày thật, hiển thị `dd/mm`, không hiện năm |
| B Khách hàng | chỉ giữ hai chữ cuối của tên (tên đệm + tên), dạng `Tên CD / Tên CR`; tên nước ngoài và tên hai chữ giữ nguyên |
| C Người làm hình | danh sách chọn từ `NGUOI_LAM_HINH`; chọn được nhiều người |
| D File đã tải | ô tích |
| E Trạng thái | ô tích, tích = đã xong hình |
| F Gói ảnh | chỉ số máy chụp: `1 chụp`, `2 chụp`, `3 chụp` |
| G Lưu ý ảnh | chỉ note về hình: màu, góc mặt, ánh sáng, kiểu ảnh khách muốn. Bỏ chung HĐ, thanh toán, lịch trình, set up máy |
| H Link album | link album gửi khách, KHÔNG dùng link Drive |
| I Tính lương | số máy x đơn giá mỗi máy; trống khi chưa chọn người |
| J Chia lương | từ 2 người trở lên thì ghi rõ, vd `2 người: A 100k, B 100k` (chia đều) |

- Ô tích ở D và E tự xanh lá khi tích; không tô cả dòng. Quy tắc định dạng có điều kiện trên D:E, công thức `=D2=TRUE`.
- Cuối bảng: TỔNG LƯƠNG, rồi lương từng người, rồi Đơn giá mỗi máy (`DON_GIA_MOI_MAY`).
- Không thêm cột thợ chụp, ngày làm hình, deadline. Không đưa số điện thoại, email, giá hợp đồng vào bảng.

## Cách tạo tab mới
1. Nhân bản tab tháng gần nhất (chuột phải tên tab > Nhân bản), đổi tên. Kiểm tra gid trên địa chỉ để chắc đang ở tab mới trước khi sửa.
2. Chèn hoặc xoá hàng ở GIỮA bảng cho đủ số đám, để công thức tổng tự giãn.
3. Xoá dữ liệu cũ ở C, D, E, H. Phím Delete làm mất ô tích, nên chèn lại bằng Chèn > Hộp kiểm.
4. Dán dữ liệu vào A:B và F:G. Dán lại công thức I:J cho mọi dòng. Sheet dùng dấu `;` giữa các đối số. Với dòng r và ô đơn giá I$n:
   - I: `=IF(Cr="";"";VALUE(LEFT(Fr;1))*I$n)`
   - J: `=IF(ISNUMBER(SEARCH(",";Cr));COUNTA(SPLIT(Cr;","))&" người: "&SUBSTITUTE(Cr;",";" "&TEXT(Ir/COUNTA(SPLIT(Cr;","))/1000;"0")&"k,")&" "&TEXT(Ir/COUNTA(SPLIT(Cr;","))/1000;"0")&"k";"")`
5. Thử vài dòng (một người, hai người) xem lương và tổng có đúng không, rồi xoá phần thử.
6. Để trống C, D, E, H cho đám chưa chụp.

## Khi được nhờ cập nhật tiến độ
- **File đã tải:** xem tên thư mục trong `THU_MUC_HINH` (chỉ đọc). Có file trên máy: tích File đã tải và ghi người làm là `NGUOI_CO_FILE_TREN_MAY`. Không có, với đám đã chụp: ghi `NGUOI_KHONG_CO_FILE`. Không ghi đè tên người dùng đã tự chọn.
- **Trạng thái:** tích khi thư mục của đám đó trong `THU_MUC_DRIVE` đã có hình của đủ số máy. Chỉ có SNP (ảnh xem trước) thì chưa xong.
- **Link album:** dán link thư mục Drive vào `ALBUM_TOOL_URL`, bấm Kiểm tra, lấy link ở mục 5. Trước khi bấm Sao chép link, mở thử link: đã có album đúng thư mục thì dùng luôn, không tạo lại để khỏi mất ảnh bìa. Link trùng tên nhưng khác thư mục thì đổi tên hiển thị cho khác rồi mới tạo. Báo nếu tên, ngày cưới hoặc ảnh bìa trên album bị sai.

## Báo cáo
Link tab mới, số đám, các dòng đã bỏ và lý do, các đám trùng tên hoặc cần người dùng quyết định.
