#!/bin/bash
# connect-{{drive}}: reconnect {{SHARE}} read-only as {{AI_USER}} (macOS / Linux).
#
#   bash {{SCRIPT_PATH}}           # asks for the {{AI_USER}} password
#   bash {{SCRIPT_PATH}} --saved   # uses the saved credential (Keychain on macOS,
#                                  # credentials file on Linux): for startup and agents
#
# No password is ever stored in this file.
#
# Exit codes: 0 = connected and read-only
#             1 = mount failed or read-only status could not be verified
#             2 = share is WRITABLE (stop and fix NAS permissions)
#             3 = no saved credential (for --saved)
#             4 = something else is mounted at the mount point

SERVER="{{SERVER}}"            # e.g. mynas.local (or its IP)
SHARE="{{SHARE}}"              # e.g. Projects
AI_USER="{{AI_USER}}"          # e.g. AI-User
MOUNT_POINT="{{MOUNT_POINT}}"  # e.g. $HOME/AI-Projects
LINUX_CRED="$HOME/.smb-{{drive}}.cred"   # Linux --saved only (chmod 600)

SAVED=0; [ "$1" = "--saved" ] && SAVED=1

urlencode() {  # so special characters in a saved password work in the mount address
  local LC_ALL=C
  local s="$1" o="" c h i
  for ((i=0; i<${#s}; i++)); do
    c="${s:i:1}"
    case "$c" in [a-zA-Z0-9.~_-]) o+="$c" ;; *) printf -v h '%%%02X' "'$c"; o+="$h" ;; esac
  done
  printf '%s' "$o"
}

mount_line() {  # the system's mount entry for MOUNT_POINT, if any
  mount | grep -F -e " on $MOUNT_POINT (" -e " on $MOUNT_POINT type " | tail -1
}

check_identity() {
  local source user options
  source=${1%% on "$MOUNT_POINT" *}
  source=$(printf '%s' "$source" | tr '[:upper:]' '[:lower:]')
  user=$(printf '%s' "$AI_USER" | tr '[:upper:]' '[:lower:]')
  case "$(uname)" in
    Darwin)
      local expected encoded
      expected=$(printf '%s' "//$AI_USER@$SERVER/$SHARE" | tr '[:upper:]' '[:lower:]')
      encoded=$(printf '%s' "//$(urlencode "$AI_USER")@$SERVER/$(urlencode "$SHARE")" | tr '[:upper:]' '[:lower:]')
      case "$1" in
        *" on $MOUNT_POINT (smbfs,"*)
          if [ "$source" = "$expected" ] || [ "$source" = "$encoded" ]; then return; fi ;;
      esac ;;
    Linux)
      local expected
      expected=$(printf '%s' "//$SERVER/$SHARE" | tr '[:upper:]' '[:lower:]')
      options=${1#*" on $MOUNT_POINT type cifs ("}
      options=$(printf '%s' "${options%)}" | tr '[:upper:]' '[:lower:]')
      if [ "$source" = "$expected" ]; then
        case "$1" in
          *" on $MOUNT_POINT type cifs ("*)
            case ",$options," in *",username=$user,"*) return ;; esac ;;
        esac
      fi ;;
  esac
  echo "WARNING: $MOUNT_POINT is not the expected SMB share ($SERVER/$SHARE) as $AI_USER."
  exit 4
}

write_probe() {  # try to create a uniquely named empty folder; it must be refused
  local d
  if d=$(LC_ALL=C mktemp -d "$MOUNT_POINT/.ai-write-test.XXXXXXXX" 2>&1); then
    rmdir "$d" 2>/dev/null
    echo "WARNING: $SHARE is WRITABLE as $AI_USER. Fix its permissions on the NAS before using it with AI."
    exit 2
  fi
  case "$d" in
    *": Permission denied"|*": Read-only file system") return ;;
  esac
  echo "Could not verify read-only access: $d"
  exit 1
}

mkdir -p "$MOUNT_POINT" || exit 1

line=$(mount_line)
if [ -n "$line" ]; then
  check_identity "$line"
  write_probe
  echo "Already connected (read-only): $MOUNT_POINT"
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
      # Note: the password is briefly visible to other processes as a command argument while mounting.
      mount_smbfs -o nobrowse "//$AI_USER:$(urlencode "$PW")@$SERVER/$SHARE" "$MOUNT_POINT"; RC=$?
      unset PW
    else
      mount_smbfs -o nobrowse "//$AI_USER@$SERVER/$SHARE" "$MOUNT_POINT"; RC=$?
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

line=$(mount_line)
[ -n "$line" ] || { echo "Mount could not be verified."; exit 1; }
check_identity "$line"
write_probe

echo "Connected read-only: $MOUNT_POINT"
ls "$MOUNT_POINT" | head -20
exit 0
