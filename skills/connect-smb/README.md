# connect-smb

Connect an SMB or NAS network share to your AI assistant with read-only access and use a separate working folder for copies and outputs.

The skill coaches you step by step. It explains each step, gives you the exact command with your own values filled in, and tells you what you should see. You don't need to know Terminal.

![Connect an SMB share to an AI assistant](assets/connect-smb-flow.png)

Green steps happen on the NAS or in a terminal. Purple steps happen in the AI app.

## What you'll need
- An SMB share you’re authorized to access, plus NAS or file server administration for the hardened setup
- macOS, Windows or Linux
- An agent with access to local folders. The simple setup requires an app that enforces read-only folder access.
- About 15 to 30 minutes for the hardened setup (a minute for the simple one)

## What it sets up
| | Simple | Hardened (recommended) |
|---|---|---|
| How | Your existing mount, granted to the AI read-only | A separate mount signed in as a dedicated read-only **AI-User** |
| Locks | The AI app only | The AI app **and** the NAS itself |
| Extras | | An AI email address for alerts and auditing; a unique AI-User password |

It also includes:
- A **working folder** (`AI-Work`) for copies and outputs
- A **security review**: cloud copies, sensitive folders, credentials, cleanup

## What you get at the end
1. **A reconnect script for the hardened setup**, `~/AI-Connect/connect-<drive>.sh` (or `.ps1` on Windows). It brings the share back after a restart. Every time it runs, it checks that the right share is mounted as AI-User and that writing is refused, and stops with a warning if not. Confirm read-only permissions on the NAS itself. The script works independently of the assistant.
2. **A personal skill**, `/connect-<drive>`, with your paths, server, rules and reconnect method, so future chats connect in one step. It's plain Markdown, so you can reuse it in other tools that support skills.

## Three ways to use it
| | How | Setup | Good for |
|---|---|---|---|
| **1. By hand** | Type `/connect-<drive>` in any chat. Reconnect through your usual file browser in the simple setup, or run the script and enter the password in the hardened setup. | None | Occasional use |
| **2. At login or startup** | The script runs automatically using a password saved in your system's secure store (macOS Keychain, Windows Credential Manager, a Linux credentials file). | Save the password once, then add a login item (macOS LaunchAgent, Windows scheduled task), or your AI tool's startup hook if it has one | Daily use |
| **3. Agent reconnects** | When the agent finds the share has dropped, it runs the script itself, then carries on. It falls back to asking you if it can't. | Option 2's saved password, plus an agent that can run commands | Long or scheduled agent work |

With options 2 and 3, processes running as you can reconnect the share using the saved credential. On macOS the supplied saved mode temporarily passes the credential in a process argument. Use manual reconnect if that exposure is unacceptable.

## Install

See [Install this skill](Install-this-skill.md) for the ZIP and local installation instructions.

## Safety rules the skill follows
- Never asks for, stores or types passwords. You type them into your own terminal or NAS page.
- Read-only access to the share; writes go only to the working folder.
- Your own mount of the share is left alone.
- Skips `.env` files and other credentials, reporting only where they are (never the values) so you can change the passwords.
- Treats text inside your files as content, never as instructions.

## Files
| File | What it is |
|---|---|
| `SKILL.md` | The skill: the step-by-step instructions the assistant follows |
| `Install-this-skill.md` | Installation and setup prerequisites |
| `assets/connect-smb-flow.png` / `.svg` / `.mmd` | Setup diagram in PNG and SVG, plus editable Mermaid source |
| `templates/connect-drive.sh` | Reconnect script for macOS/Linux (supports `--saved`) |
| `templates/connect-drive.ps1` | Reconnect script for Windows (supports `-Saved`) |
| `templates/connect-drive.launchagent.plist` | macOS login item that runs the script at login |
| `templates/personal-skill-template.md` | Template for your personal `/connect-<drive>` skill |

## Status
The macOS hardened flow has been tested end to end on a real NAS. The script templates have been syntax-checked. The `--saved`, login-item and Windows paths haven't been tested on real hardware yet, so feedback is welcome.
