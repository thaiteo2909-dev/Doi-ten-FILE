#!/bin/bash
for p in /opt/homebrew/bin /usr/local/bin; do PATH="$p:$PATH"; done
D="$(cd "$(dirname "$0")" && pwd)"; . "$D/config.sh"
F="$(ls -t "$RAW/rclone" | grep -iE '\.(zip|rar|7z)$' | head -1)"; Z="$RAW/rclone/$F"; N="$F"
echo ">> Giải nén + kiểm tra CRC: $Z"
case "$F" in
  *.zip|*.ZIP) /usr/bin/python3 "$D/giai_nen_kiem_tra.py" "$RAW" "$Z"; RC=$? ;;
  *) command -v unar >/dev/null || brew install unar
     /usr/bin/python3 "$D/giai_nen_rar.py" "$RAW" "$Z" "$(dirname "$(command -v unar)")"; RC=$? ;;
esac
if [ $RC -eq 0 ]; then "$D/notify.sh" "✅ Giải nén xong, đủ file + CRC đúng: $N — nhắn Claude \"xong\""
else "$D/notify.sh" "❌ Giải nén/kiểm tra có LỖI: $N — nhắn Claude"; fi
read -p "Nhấn Enter để đóng..."
