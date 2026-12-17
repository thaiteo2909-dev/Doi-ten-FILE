#!/bin/bash
D="$(cd "$(dirname "$0")" && pwd)"; . "$D/config.sh"
Z="$RAW/rclone/$(ls -t "$RAW/rclone" | grep -i "\.zip$" | head -1)"; N="$(basename "$Z")"
echo ">> Giải nén + kiểm tra CRC: $Z"
/usr/bin/python3 "$D/giai_nen_kiem_tra.py" "$RAW" "$Z"
if [ $? -eq 0 ]; then "$D/notify.sh" "✅ Giải nén xong, đủ file + CRC đúng: $N — nhắn Claude \"xong\""
else "$D/notify.sh" "❌ Giải nén/kiểm tra có LỖI: $N — nhắn Claude"; fi
read -p "Nhấn Enter để đóng..."
