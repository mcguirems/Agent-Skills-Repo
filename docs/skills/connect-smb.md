---
title: Connect SMB
description: Set up read-only access to an SMB or NAS share and work on copies in a separate folder.
status: active
---

# Connect SMB

SOURCE:

- [Download the installable ZIP](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/connect-smb/connect-smb.zip)
- [View the skill folder on GitHub](https://github.com/mcguirems/Agent-Skills-Repo/tree/main/skills/connect-smb)
- [Read the raw SKILL.md](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/connect-smb/SKILL.md)

## When to use it

Use Connect SMB to give an assistant read-only access to files on an SMB network share from macOS, Windows, or Linux. The skill walks through mounting the share, confirming access, and setting up a separate working folder for copies and outputs.

- **Simple setup** uses an existing mount with an app-enforced read-only folder grant.
- **Hardened setup** uses a separate mount with a dedicated read-only NAS account. It includes a reconnect script and can generate a personal skill for the share.

## Setup flow

![Connect SMB flowchart showing the simple and hardened setup paths, followed by working folder setup and reconnect options](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/connect-smb/assets/connect-smb-flow.png)

## When to skip it

Skip this skill when the assistant needs to edit files in place, the server uses a different file-sharing protocol, or the assistant cannot reach the mounted path under the required permissions.

## Included files

- `SKILL.md`, `README.md`, and `Install-this-skill.md`
- Flow diagram in PNG and SVG
- Bash and PowerShell reconnect templates
- macOS LaunchAgent template
- Personal share skill template

Extract the ZIP and keep the complete `connect-smb/` folder together when installing it. [Installation instructions](https://github.com/mcguirems/Agent-Skills-Repo/blob/main/skills/connect-smb/Install-this-skill.md)
