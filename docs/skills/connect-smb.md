---
title: Connect SMB
description: "Set up read-only access to an SMB or NAS share and work on copies in a separate folder."
skill: connect-smb
version: 1.1.0
updated: 2026-12-11
audience: general
works_with: [codex, claude]
requires: []
status: active
---

# Connect SMB

## Source

- [Download the installable ZIP](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/connect-smb/connect-smb.zip)
- [View the skill folder on GitHub](https://github.com/mcguirems/Agent-Skills-Repo/tree/main/skills/connect-smb)
- [Read the raw SKILL.md](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/connect-smb/SKILL.md)

## Purpose

Connect SMB gives an AI assistant read-only access to an SMB share while keeping copies and outputs in a separate working folder.

## When to use it

Use Connect SMB to give an assistant read-only access to files on an SMB network share from macOS, Windows, or Linux. The skill walks through mounting the share, confirming access, and setting up a separate working folder for copies and outputs.

- **Simple setup** uses an existing mount with an app-enforced read-only folder grant.
- **Hardened setup** uses a separate mount with a dedicated read-only NAS account. It includes a reconnect script and can generate a personal skill for the share.

## When not to use it

Skip this skill when the assistant needs to edit files in place, the server uses a different file-sharing protocol, or the assistant cannot reach the mounted path under the required permissions.

## Setup flow

```mermaid
---
title: Connect an SMB share to an AI assistant
config:
  htmlLabels: false
---
flowchart TD
    accTitle: Connect an SMB share to an AI assistant
    accDescr: The simple setup grants read-only access to an existing mount. The hardened setup mounts as a dedicated read-only NAS account and offers scripted reconnect options.

    A["Identify the SMB share"] --> B{"Choose a setup"}
    B -- Simple --> S1["Grant read-only access to the existing mount"]
    B -- Hardened --> H1["Set up an email address for NAS alerts"]
    H1 --> H2["Create a dedicated read-only NAS account"]
    H2 --> H3["Prepare a mount folder or drive letter"]
    H3 --> H4["Mount as the dedicated account"]
    H4 --> H5["Verify that writes are blocked"]
    H5 --> H6["Grant read-only access in the app"]

    S1 --> SW["Create a working folder for copies"]
    SW --> SK["Create a personal connection skill"]
    SK --> SM["Reconnect manually as needed"]

    H6 --> HW["Create working and script folders"]
    HW --> HK["Create the personal skill and reconnect script"]
    HK --> U["Reconnect manually, at login, or by the agent"]

    classDef neutral fill:#F4F4F2,stroke:#878787,color:#2C2C2C
    classDef nas fill:#E1F5EE,stroke:#0F6E56,color:#085041
    classDef app fill:#EEEDFE,stroke:#534AB7,color:#3C3489

    class A,B,SM,U neutral
    class H1,H2,H3,H4,H5 nas
    class S1,H6,SW,SK,HW,HK app
```

Green steps happen on the NAS or in a terminal. Purple steps happen in the AI app.

[Open the full-size flowchart](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/connect-smb/assets/connect-smb-flow.png) · [Download the Mermaid source](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/connect-smb/assets/connect-smb-flow.mmd)

## Included files

- `SKILL.md`, `README.md`, and `Install-this-skill.md`
- Setup diagram in PNG and SVG, plus editable Mermaid source
- Bash and PowerShell reconnect templates
- macOS LaunchAgent template
- Personal share skill template

Extract the ZIP and keep the complete `connect-smb/` folder together when installing it.

## Requirements

None for connectors. You need an SMB share and an assistant with local folder access. The simple setup requires an enforced read-only folder grant. The hardened setup requires a dedicated read-only NAS account.

## Install

[Installation instructions](https://github.com/mcguirems/Agent-Skills-Repo/blob/main/skills/connect-smb/Install-this-skill.md)

## Example requests

- “Help me connect my NAS share with read-only access.”
- “Set up a dedicated read-only NAS account and a reconnect script for this share.”

## Changes

- 2026-12-11 · 1.1.0 — Verify the mounted share on every reconnect and use an agent-neutral setup diagram.
