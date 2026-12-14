# MVF Project Registry

## Purpose

`mvf-project-registry` reconciles local project folders, Google Drive inventories, and Miro boards into a review CSV and workbook. After the user approves the draft, the skill updates the existing team-facing Google Sheet in place and verifies the result.

## When To Use

Use this skill when you need to rescan the MyVeloFit `100 - Projects` source set, reconcile numbering and naming decisions, rebuild the master registry outputs, or refresh the shared registry sheet.

Good fits include:
- local project inventory refreshes
- Drive inventory refreshes
- Miro board inventory refreshes
- canonical registry rebuilds
- team-facing sheet refreshes
- config-driven override updates

## When Not To Use

Do not use this skill for one-off spreadsheet cleanup, unrelated reporting work, or destructive renames and moves across source systems unless the workflow is explicitly expanded to handle that.

## Included Files

- `SKILL.md`
- `README.md`
- `Install-this-skill.md`
- `references/publishing-notes.md`

## Required Environment

Run the workflow from the authorized `108-Project-Registry` workspace or an isolated copy. The workspace supplies the config, scripts, and inventory files.

Operational dependencies are documented in `SKILL.md` and `references/publishing-notes.md`, including:
- Google Drive connector
- Google Sheets connector with read access for comparison and write access for an approved update
- Miro connector
- spreadsheet workbook build runtime

## Transportability

See the [installation guide](Install-this-skill.md) for setup and runtime requirements.

Use the packaged `mvf-project-registry.zip` artifact when you want a single-file handoff that preserves the expected folder structure.

## Canonical Path

- `skills/mvf-project-registry/SKILL.md`
