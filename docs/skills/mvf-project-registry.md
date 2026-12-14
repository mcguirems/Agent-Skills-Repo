---
title: MVF Project Registry
description: "Reconcile MyVeloFit project records from local folders, Google Drive, and Miro, then update the existing Google Sheet after review."
skill: mvf-project-registry
version: 1.1.0
updated: 2026-12-14
audience: myvelofit
works_with: [codex, claude]
requires: [google-drive, google-sheets, miro, project-registry-workspace]
status: active
---

# MVF Project Registry

## Source

- [Download the installable `.zip`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/mvf-project-registry/mvf-project-registry.zip)
- [Download the skill source on GitHub](https://github.com/mcguirems/Agent-Skills-Repo/tree/main/skills/mvf-project-registry)
- [Direct `SKILL.md`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/mvf-project-registry/SKILL.md)

## Purpose

`mvf-project-registry` builds a review CSV and workbook from local project folders, Google Drive, and Miro. It compares the draft with the existing Google Sheet and updates that sheet in place after approval.

## When to use it

Use this skill when you need to refresh the registry workflow end to end, including rescanning local projects, refreshing Drive and Miro inventories, rebuilding the canonical outputs, and updating the shared sheet.

Good fits include:
- local inventory rescans
- Drive inventory refreshes
- Miro registry board refreshes
- canonical registry rebuilds
- reviewing name, link, scope, and source coverage changes before refreshing the team-facing Sheet
- override and scope-rule updates

## Review and publish

The draft identifies refreshed sources, sources that relied on a prior snapshot, and unresolved findings. Validation distinguishes duplicate local project keys from multiple Miro boards for the same project. Confirm the live registry still matches the reviewed baseline before updating it. After approval, write to the existing tabs, preserve the share link and formatting, and verify the written rows.

## When not to use it

Do not use this skill for:
- unrelated spreadsheet formatting work
- one-off reporting tasks outside the registry workflow
- destructive moves, renames, or deletions unless the workflow is explicitly expanded
- publishing another skill to this repo

## Included Files

- `SKILL.md`
- `README.md`
- `Install-this-skill.md`
- `mvf-project-registry.zip`
- `references/publishing-notes.md`

## Canonical Runtime Location

- `skills/mvf-project-registry/SKILL.md`

## Requirements

The ZIP installs the skill instructions. Run the workflow from the authorized `108-Project-Registry` workspace or an isolated copy with its config, scripts, and inventory files.

Operational dependencies include:
- Google Drive and Miro access to refresh inventories
- Google Sheets read access for comparison and write access for approved updates
- Python 3 and Node.js with the workspace spreadsheet runtime for `.xlsx` generation

## Install

[Installation instructions](https://github.com/mcguirems/Agent-Skills-Repo/blob/main/skills/mvf-project-registry/Install-this-skill.md)

The packaged `.zip` is the preferred download for moving this skill into another agent environment because it preserves the required folder structure in one file.

## Example requests

- “Refresh the MyVeloFit product registry from local files, Drive, and Miro.”
- “Rebuild the master registry and validate the current scope rules.”
- “Compare the rebuilt registry with the live Sheet and show me the changes before updating it.”

## Changes

- 2026-12-14 · 1.1.0 — Review scope, source coverage, and duplicate findings before updating the existing Google Sheet in place.
- 2026-07-09 · 1.0.0 — Baseline published skill.
