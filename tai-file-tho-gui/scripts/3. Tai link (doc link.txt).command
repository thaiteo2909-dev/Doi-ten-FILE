#!/bin/bash
for p in /opt/homebrew/bin /usr/local/bin; do PATH="$p:$PATH"; done
D="$(cd "$(dirname "$0")" && pwd)"; . "$D/config.sh"
LINK=$(head -1 "$D/link.txt")
LOCK="/tmp/tai_$(echo "$LINK" | md5 -q 2>/dev/null || echo x)"
mkdir "$LOCK" 2>/dev/null || { echo "!! Link này ĐANG được tải ở cửa sổ khác — không chạy trùng."; read -p "Nhấn Enter để đóng..."; exit 1; }
trap 'rmdir "$LOCK"' EXIT
DEST="$RAW/rclone"
[ -d "$RAW" ] || { "$D/notify.sh" "❌ Không thấy thư mục đích (ổ chưa cắm?)"; exit 1; }
mkdir -p "$DEST"
OPT=(-P --multi-thread-streams 8 --retries 20 --low-level-retries 50 --retries-sleep 30s)
# bo_qua.txt (tuỳ chọn): mỗi dòng 1 mẫu file KHÔNG tải, vd *.mov
[ -s "$D/bo_qua.txt" ] && OPT+=(--ignore-case --exclude-from "$D/bo_qua.txt")
ID=$(echo "$LINK" | sed -nE 's#.*/folders/([^/?&]+).*#\1#p')
if [ -n "$ID" ]; then
  DEST="$DEST/thu_muc_${ID:0:8}"; mkdir -p "$DEST"   # mỗi link thư mục 1 thư mục con, không lẫn khi tải song song
  echo ">> Tải THƯ MỤC $ID vào $DEST"; rclone copy gdrive: "$DEST" --drive-root-folder-id "$ID" "${OPT[@]}"; RC=$?
else
  ID=$(echo "$LINK" | sed -nE 's#.*/file/d/([^/?&]+).*#\1#p; s#.*[?&]id=([^&]+).*#\1#p' | head -1)
  echo ">> Tải FILE $ID"; rclone backend copyid gdrive: "$ID" "$DEST/" "${OPT[@]}"; RC=$?
fi
NEW=$(ls -t "$DEST" | head -1)
if [ $RC -eq 0 ]; then "$D/notify.sh" "✅ Tải xong: $NEW — nhắn Claude \"xong\""; echo "=== XONG: $NEW ==="
else "$D/notify.sh" "❌ Tải LỖI ($LINK)"; echo "=== LỖI ==="; fi
read -p "Nhấn Enter để đóng..."
