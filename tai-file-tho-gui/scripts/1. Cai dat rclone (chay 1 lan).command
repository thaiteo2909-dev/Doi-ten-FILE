#!/bin/bash
. "$(dirname "$0")/config.sh"
echo "=== CÀI ĐẶT RCLONE (chạy 1 lần, và chạy lại khi Google đòi đăng nhập lại ~7 ngày/lần) ==="
for p in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$p" ] && eval "$($p shellenv)"; done
if ! command -v brew >/dev/null 2>&1; then
  echo ">> Cài Homebrew (có thể hỏi mật khẩu máy Mac)..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  for p in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$p" ] && eval "$($p shellenv)"; done
fi
brew install rclone || exit 1
if rclone lsd gdrive: --max-depth 1 >/dev/null 2>&1 && rclone config show gdrive | grep -q "$GDRIVE_CLIENT_ID"; then
  echo ">> Đã có kết nối Google Drive (gdrive)."
else
  rclone config delete gdrive 2>/dev/null
  echo ">> Trình duyệt mở ra: đăng nhập $GDRIVE_ACCOUNT và bấm Cho phép (cảnh báo 'chưa xác minh' → Nâng cao → Tiếp tục)."
  rclone config create gdrive drive client_id="$GDRIVE_CLIENT_ID" client_secret="$GDRIVE_CLIENT_SECRET" scope=drive || { echo "LỖI kết nối"; read; exit 1; }
fi
echo "=== XONG ==="; read -p "Nhấn Enter để đóng..."
