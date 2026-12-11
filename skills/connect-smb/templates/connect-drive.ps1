# connect-{{drive}}: reconnect {{SHARE}} read-only as {{AI_USER}} (Windows PowerShell).
#
#   powershell -ExecutionPolicy Bypass -File "{{SCRIPT_PATH}}"          # asks for the password
#   powershell -ExecutionPolicy Bypass -File "{{SCRIPT_PATH}}" -Saved   # uses the password saved
#                                     # in Windows Credential Manager: for startup and agents
#
# No password is ever stored in this file.
param([switch]$Saved)

$Server = "{{SERVER}}"     # e.g. 192.168.1.50 (use the IP if your own mapping uses the name)
$Share  = "{{SHARE}}"      # e.g. Projects
$User   = "{{AI_USER}}"    # e.g. AI-User
$Drive  = "{{DRIVE}}:"     # e.g. R:

if (Test-Path "$Drive\") { Write-Host "Already connected: $Drive"; exit 0 }

if ($Saved) {
  # At startup the network can take a moment: wait up to a minute for the NAS.
  for ($i = 0; $i -lt 6; $i++) { if (Test-Connection $Server -Count 1 -Quiet) { break }; Start-Sleep 10 }
  net use $Drive "\\$Server\$Share" /persistent:no      # uses the saved credential for $Server
} else {
  net use $Drive "\\$Server\$Share" /user:$User /persistent:no
}
if ($LASTEXITCODE -ne 0) {
  Write-Host "Mount failed. If you see error 1219, use the server's IP instead of its name (or the reverse) in `$Server above. With -Saved, check: cmdkey /list"
  exit 1
}

# Safety check: the share must refuse writes.
try {
  Set-Content -Path "$Drive\.ai-write-test" -Value "x" -ErrorAction Stop
  Remove-Item "$Drive\.ai-write-test" -ErrorAction SilentlyContinue
  Write-Warning "$Share is WRITABLE as $User. Fix its permissions on the NAS before using it with AI."
  exit 2
} catch {
  Write-Host "Connected read-only: $Drive"
  Get-ChildItem "$Drive\" | Select-Object -First 20 Name
}
