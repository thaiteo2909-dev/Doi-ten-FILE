#!/bin/bash
# Gửi iMessage: notify.sh "nội dung"
. "$(dirname "$0")/config.sh"
osascript - "$1" "$NOTIFY_TO" <<'OSA' 2>/dev/null
on run argv
  set msg to item 1 of argv
  set toAddr to item 2 of argv
  tell application "Messages"
    try
      set svc to 1st account whose service type = iMessage
      send msg to participant toAddr of svc
    on error
      set svc to 1st service whose service type = iMessage
      send msg to buddy toAddr of svc
    end try
  end tell
end run
OSA
