#!/bin/bash
for p in /opt/homebrew/bin /usr/local/bin; do PATH="$p:$PATH"; done
D="$(cd "$(dirname "$0")" && pwd)"; . "$D/config.sh"
LINK=$(head -1 "$D/link.txt"); DEST="$RAW/rclone"
[ -d "$RAW" ] || { "$D/notify.sh" "❌ Không thấy ổ/thư mục đích"; exit 1; }
mkdir -p "$DEST"
OPT=(-P --multi-thread-streams 8 --retries 20 --low-level-retries 50 --retries-sleep 30s)
ID=$(echo "$LINK" | sed -nE 's#.*/folders/([^/?&]+).*#\1#p')
if [ -n "$ID" ]; then rclone copy gdrive: "$DEST" --drive-root-folder-id "$ID" "${OPT[@]}"; RC=$?
else
  ID=$(echo "$LINK" | sed -nE 's#.*/file/d/([^/?&]+).*#\1#p; s#.*[?&]id=([^&]+).*#\1#p' | head -1)
  rclone backend copyid gdrive: "$ID" "$DEST/" "${OPT[@]}"; RC=$?
fi
NEW=$(ls -t "$DEST" | head -1)
if [ $RC -eq 0 ]; then "$D/notify.sh" "✅ Tải xong: $NEW — nhắn Claude \"xong\""; echo "=== XONG: $NEW ==="
else "$D/notify.sh" "❌ Tải LỖI ($LINK)"; echo "=== LỖI ==="; fi
read -p "Nhấn Enter để đóng..."
