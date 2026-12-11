# connect-{{drive}}: reconnect {{SHARE}} read-only as {{AI_USER}} (Windows PowerShell).
#
#   powershell -ExecutionPolicy Bypass -File "{{SCRIPT_PATH}}"          # asks for the password
#   powershell -ExecutionPolicy Bypass -File "{{SCRIPT_PATH}}" -Saved   # uses the credential saved
#                                     # in Windows Credential Manager: for startup and agents
#
# No password is ever stored in this file.
#
# Exit codes: 0 = connected and read-only
#             1 = mount failed or read-only status could not be verified
#             2 = share is WRITABLE (stop and fix NAS permissions)
#             3 = no saved credential (for -Saved)
#             4 = the drive letter is in use by something else
param([switch]$Saved)

$Server = "{{SERVER}}"     # e.g. 192.168.1.50 (use the IP if your own mapping uses the name)
$Share  = "{{SHARE}}"      # e.g. Projects
$User   = "{{AI_USER}}"    # e.g. AI-User
$Drive  = "{{DRIVE}}:"     # e.g. R:
$Expected = "\\$Server\$Share"

function Get-RemotePath {
  # Which network share is mapped to $Drive (null if none). Locale-independent.
  try { (Get-SmbMapping -LocalPath $Drive -ErrorAction Stop).RemotePath } catch { $null }
}

function Test-Identity {
  $remote = Get-RemotePath
  if (-not $remote -or $remote -ne $Expected) {
    Write-Warning "$Drive is not $Expected (found: $(if ($remote) { $remote } else { 'a local or unknown drive' })). Choose another drive letter."
    exit 4
  }
}

function Test-WriteBlocked {
  # Try to create a uniquely named empty folder; it must be refused.
  $probe = Join-Path "$Drive\" (".ai-write-test-" + [guid]::NewGuid())
  try {
    New-Item -ItemType Directory -Path $probe -ErrorAction Stop | Out-Null
  } catch {
    $win32Code = $_.Exception.HResult -band 0xFFFF
    if ($_.CategoryInfo.Category -eq 'PermissionDenied' -or $win32Code -in 5, 19) { return }
    Write-Warning "Could not verify read-only access: $_"
    exit 1
  }
  Remove-Item -LiteralPath $probe -ErrorAction SilentlyContinue
  Write-Warning "$Share is WRITABLE. Fix its permissions on the NAS before using it with AI."
  exit 2
}

if ((Get-RemotePath) -or (Get-PSDrive -Name ($Drive.TrimEnd(':')) -ErrorAction SilentlyContinue)) {
  Test-Identity
  Test-WriteBlocked
  Write-Host "Already connected (read-only): $Drive"
  exit 0
}

if ($Saved) {
  $credential = cmdkey "/list:$Server"
  if ($LASTEXITCODE -ne 0) {
    Write-Warning "Could not check Credential Manager for $Server."
    exit 1
  }
  if (-not ($credential -match ("\bDomain:target=" + [regex]::Escape($Server) + "\s*$"))) {
    Write-Warning "No saved SMB credential for $Server. Run without -Saved, or save one first."
    exit 3
  }
  # At startup the network can take a moment: wait up to a minute for the NAS.
  for ($i = 0; $i -lt 6; $i++) { if (Test-Connection $Server -Count 1 -Quiet) { break }; Start-Sleep 10 }
  net use $Drive $Expected /persistent:no      # uses the credential saved for $Server
} else {
  net use $Drive $Expected /user:$User /persistent:no
}
if ($LASTEXITCODE -ne 0) {
  Write-Host "Mount failed. If you see error 1219, use the server's IP instead of its name (or the reverse) in `$Server above. With -Saved, check: cmdkey /list"
  exit 1
}

Test-Identity
Test-WriteBlocked

Write-Host "Connected read-only: $Drive"
Get-ChildItem "$Drive\" | Select-Object -First 20 Name
exit 0
