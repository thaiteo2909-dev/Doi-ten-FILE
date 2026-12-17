#!/bin/bash
"$(dirname "$0")/notify.sh" "✅ Thử thông báo tải Drive" && echo "Đã gửi tin thử." || echo "Gửi lỗi."
read -p "Nhấn Enter để đóng..."
