#!/bin/bash
# connect-{{drive}}: reconnect {{SHARE}} read-only as {{AI_USER}} (macOS / Linux).
#
#   bash {{SCRIPT_PATH}}           # asks for the {{AI_USER}} password
#   bash {{SCRIPT_PATH}} --saved   # uses the saved password (Keychain on macOS,
#                                  # credentials file on Linux): for startup and agents
#
# No password is ever stored in this file.

SERVER="{{SERVER}}"            # e.g. mynas.local (or its IP)
SHARE="{{SHARE}}"              # e.g. Projects
AI_USER="{{AI_USER}}"          # e.g. AI-User
MOUNT_POINT="{{MOUNT_POINT}}"  # e.g. $HOME/AI-Projects
LINUX_CRED="$HOME/.smb-{{drive}}.cred"   # Linux --saved only (chmod 600)

SAVED=0; [ "$1" = "--saved" ] && SAVED=1

urlencode() {  # so special characters in a saved password work in the mount address
  local s="$1" o="" c h i
  for ((i=0; i<${#s}; i++)); do
    c="${s:i:1}"
    case "$c" in [a-zA-Z0-9.~_-]) o+="$c" ;; *) printf -v h '%%%02X' "'$c"; o+="$h" ;; esac
  done
  printf '%s' "$o"
}

mkdir -p "$MOUNT_POINT"

if mount | grep -q " on $MOUNT_POINT "; then
  echo "Already connected: $MOUNT_POINT"
  exit 0
fi

# At startup the network can take a moment: wait up to a minute for the NAS.
if [ $SAVED = 1 ]; then
  for i in 1 2 3 4 5 6; do ping -c 1 "$SERVER" >/dev/null 2>&1 && break; sleep 10; done
fi

case "$(uname)" in
  Darwin)
    if [ $SAVED = 1 ]; then
      PW=$(security find-internet-password -a "$AI_USER" -s "$SERVER" -w 2>/dev/null) || {
        echo "No saved password in Keychain for $AI_USER@$SERVER. Run without --saved, or save one first."; exit 3; }
      mount_smbfs "//$AI_USER:$(urlencode "$PW")@$SERVER/$SHARE" "$MOUNT_POINT"; RC=$?
      unset PW
    else
      mount_smbfs "//$AI_USER@$SERVER/$SHARE" "$MOUNT_POINT"; RC=$?
    fi ;;
  Linux)
    if [ $SAVED = 1 ]; then
      [ -f "$LINUX_CRED" ] || { echo "No credentials file at $LINUX_CRED. Run without --saved, or create it first."; exit 3; }
      sudo -n mount -t cifs "//$SERVER/$SHARE" "$MOUNT_POINT" \
        -o ro,credentials="$LINUX_CRED",uid="$(id -u)",gid="$(id -g)"; RC=$?
    else
      sudo mount -t cifs "//$SERVER/$SHARE" "$MOUNT_POINT" \
        -o ro,username="$AI_USER",uid="$(id -u)",gid="$(id -g)"; RC=$?
    fi ;;
  *) echo "Unsupported system: $(uname)"; exit 1 ;;
esac

[ $RC -eq 0 ] || { echo "Mount failed. If it says 'File exists', try the server's IP instead of its name (or the reverse) in SERVER above."; exit 1; }

# Safety check: the share must refuse writes.
if touch "$MOUNT_POINT/.ai-write-test" 2>/dev/null; then
  rm -f "$MOUNT_POINT/.ai-write-test"
  echo "WARNING: $SHARE is WRITABLE as $AI_USER. Fix its permissions on the NAS before using it with AI."
  exit 2
fi

echo "Connected read-only: $MOUNT_POINT"
ls "$MOUNT_POINT" | head -20
