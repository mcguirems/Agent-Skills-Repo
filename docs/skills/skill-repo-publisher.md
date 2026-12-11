---
title: Skill Repo Publisher
description: "Package skills for the Agent Skills Repo, including Flowershow documentation and an installable ZIP."
skill: skill-repo-publisher
version: 1.1.0
updated: 2026-12-11
audience: personal
works_with: [codex, claude]
requires: [agent-skills-repo, local-filesystem]
status: active
---

# Skill Repo Publisher

## Source

- [Download the installable `.zip`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/skill-repo-publisher/skill-repo-publisher.zip)
- [Download the skill source on GitHub](https://github.com/mcguirems/Agent-Skills-Repo/tree/main/skills/skill-repo-publisher)
- [Direct `SKILL.md`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/skill-repo-publisher/SKILL.md)

## Purpose

`skill-repo-publisher` takes an existing source skill from another local folder, copies it into this repo as a transportable canonical package, and generates the public documentation and download assets needed for publication.

## When to use it

Use this skill when you need to:
- start from inside `000-skills-repo`
- import a skill from another local folder
- normalize it for portability inside this repo
- create or update the matching Flowershow page
- build a one-click downloadable `.zip`
- decide at the end between `1. Publish now` and `2. Stop now`

## When not to use it

Do not use this skill for ordinary edits to a skill that is already packaged correctly in this repo unless the task also includes repackaging or republishing.

## Output

The skill is designed to produce:

1. a canonical repo copy under `skills/<slug>/`
2. a rebuilt `.zip` inside that skill folder
3. a public Flowershow page under `docs/skills/<slug>.md` with release metadata and a change history
4. an updated public catalogue entry and regenerated agent indexes
5. a final numbered choice after the file prep is complete:
   - `1. Publish now`
   - `2. Stop now`

## Flowershow Publishing

This skill assumes this repo uses Git-based Flowershow publishing: generated Markdown pages live under `docs/`, and the normal publish path is to commit and push the repo changes so the connected Flowershow site can rebuild. The skill should not run `fl` CLI commands unless the user explicitly says this repo is published through the Flowershow CLI.

## Included Files

- `SKILL.md`
- `README.md`
- `Install-this-skill.md`

## Requirements

Access to the Agent Skills Repo workspace and the source skill folder. Publishing requires permission to push to the repository.

## Install

[Installation instructions](https://github.com/mcguirems/Agent-Skills-Repo/blob/main/skills/skill-repo-publisher/Install-this-skill.md)

## Example requests

- “From this repo, import a local skill folder and package it.”
- “Ask me for the source directory, then make this skill transportable and create the public Flowershow page.”
- “Import this source skill, rebuild the zip, add the page to the index, then ask whether to publish.”

## Changes

- 2026-12-11 · 1.1.0 — Add release metadata, change history, ZIP rebuild, and agent index steps.
- 2026-09-21 · 1.0.0 — Baseline published workflow.
