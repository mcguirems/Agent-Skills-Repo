# Install MVF Project Registry

`mvf-project-registry` installs the workflow instructions for the MyVeloFit Project Registry. Run the workflow from the authorized `108-Project-Registry` workspace or an isolated copy.

## What To Install

Install the full `mvf-project-registry/` folder, or unzip `mvf-project-registry.zip` and install the extracted `mvf-project-registry/` folder.

Preserve the folder name exactly and keep these contents together:

- `SKILL.md`
- `README.md`
- `Install-this-skill.md`
- `references/publishing-notes.md`

`SKILL.md` must remain at the root of the installed folder.

## Generic Install Steps

1. Download the skill folder or the packaged `.zip`.
2. Copy `mvf-project-registry/` into your agent's skills directory.
3. Confirm that `SKILL.md` is at `.../mvf-project-registry/SKILL.md`.
4. Keep the bundled `references/` folder with it.
5. Restart or refresh the agent if the skill does not appear immediately.

If an older version already exists, replace it only after confirming that you want to overwrite it.

## Common Install Locations

### Codex

- Personal skills can go in `~/.agents/skills/mvf-project-registry/`.
- Project skills can go in `.agents/skills/mvf-project-registry/`.

### Claude-compatible local environments

Use the configured skills directory in a local file-based client. In a Claude client that accepts custom skill archives, upload `mvf-project-registry.zip` and confirm the client can use the required workspace and connectors.

### Other file-based agents

Install the folder into that agent's equivalent shared skills directory, preserving the same top-level folder name.

## Required Runtime Context

After install, this skill still expects:
- The authorized workspace, with its config, inventory files, and the scripts listed in `SKILL.md`
- Python 3 and Node.js with the workspace spreadsheet runtime for the local review artifacts
- Google Drive and Miro access to refresh source inventories
- Google Sheets read access to compare the draft and write access to update the existing registry after approval

## After Install

Confirm:
- the final installed path
- that `references/` was included
- that the target workspace contains the referenced scripts and config
- that the required connectors are available in the target agent
- whether the agent needs a restart or refresh

## Update

Replace the existing installed folder with the latest packaged `mvf-project-registry/` folder.

## Uninstall

Delete the installed `mvf-project-registry/` folder from the agent's skills directory.
