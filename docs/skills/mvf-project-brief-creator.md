---
title: MyVeloFit Project Brief Creator
description: "Turn rough MyVeloFit project inputs into a seven-section project brief."
skill: mvf-project-brief-creator
version: 1.0.0
updated: 2026-06-04
audience: myvelofit
works_with: [codex, claude]
requires: []
status: active
---

# MyVeloFit Project Brief Creator

## Source

- [Download the installable `.zip`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/mvf-project-brief-creator/mvf-project-brief-creator.zip)
- [Download the skill source on GitHub](https://github.com/mcguirems/Agent-Skills-Repo/tree/main/skills/mvf-project-brief-creator)
- [Direct `SKILL.md`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/mvf-project-brief-creator/SKILL.md)

## Purpose

`mvf-project-brief-creator` turns rough project inputs into a complete MyVeloFit project brief in the standard seven-section markdown structure.

## When to use it

Use this skill when you have early planning material and need a structured brief that clarifies rationale, scope, ownership, dependencies, milestones, and success metrics.

Good fits include:
- feature concepts
- app initiatives
- launch planning
- strategic updates
- scoped operational workstreams

## When not to use it

Do not use this skill for:
- purely technical specs
- vague concepts with no defined project shape
- short implementation tasks
- lightweight ticket writing

## Output Structure

The skill follows the reference project-brief template and is designed to surface missing decisions explicitly with `[Update Required]` markers instead of fabricating specifics.

## Included Files

- `SKILL.md`
- `README.md`
- `Install-this-skill.md`
- `mvf-project-brief-creator.zip`
- `references/project-brief-template.md`
- `references/company-context.md`
- `references/example-project-brief-notes.md`
- `agents/openai.yaml`
- `source/gpt-instructions.md`
- `assets/source-pdfs/`

## Canonical Runtime Location

- `skills/mvf-project-brief-creator/SKILL.md`

## Requirements

None for connectors. Provide the relevant MyVeloFit project inputs and business context.

## Install

[Installation instructions](https://github.com/mcguirems/Agent-Skills-Repo/blob/main/skills/mvf-project-brief-creator/Install-this-skill.md)

The packaged `.zip` is the preferred download for moving this skill into another LLM or agent environment because it preserves the required folder structure in one file.

## Example requests

- “Turn these notes into a MyVeloFit project brief.”
- “Draft the seven-section project brief for this feature launch.”
- “Use this Asana export and identify any missing decisions in the brief.”

## Changes

- 2026-06-04 · 1.0.0 — Baseline published skill.
