# Install Connect SMB

## Install the skill folder

1. Extract `connect-smb.zip` or download the canonical skill folder from the repository.
2. Add the complete `connect-smb/` folder to the location your agent uses for file-based skills. Keep `SKILL.md` at the root and keep `assets/` and `templates/` alongside it.
3. Refresh your agent’s skill list or start a new session.
4. Invoke the skill and name the SMB share you want to set up. The walkthrough will confirm which local folder controls your agent supports.

The simple setup requires an app that enforces a read-only folder grant. The hardened setup requires a dedicated read-only account on the SMB server and a way for the agent to access the mounted share. Both use a separate working folder. The templates are filled in during setup, so you can install the skill before creating a NAS account or choosing a mount point.

The setup diagram is bundled as a PNG and SVG. The Mermaid source in `assets/` is available for editing or rendering in apps that support it.

## Codex

Place the extracted folder at `~/.agents/skills/connect-smb/` for personal use or `.agents/skills/connect-smb/` in a repository. Invoke it with `$connect-smb`.

[OpenAI’s skill installation reference](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

## Claude

For a Claude client that accepts custom skill archives, upload `connect-smb.zip` through its custom skills interface. In a file-based Claude environment, use its configured skills directory. Use a Claude client with the local folder capabilities described in the skill to perform the setup.

[Claude’s custom skill instructions](https://support.claude.com/en/articles/12512180-use-skills-in-claude)
