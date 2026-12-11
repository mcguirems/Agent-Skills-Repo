---
title: MyVeloFit Working Backwards Brief
description: "Convert a MyVeloFit project brief into a press release, customer FAQ, and internal FAQ."
skill: mvf-working-backwards-brief
version: 1.0.0
updated: 2026-06-04
audience: myvelofit
works_with: [codex, claude]
requires: []
status: active
---

# MyVeloFit Working Backwards Brief

## Source

- [Download the installable `.zip`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/mvf-working-backwards-brief/mvf-working-backwards-brief.zip)
- [Download the skill source on GitHub](https://github.com/mcguirems/Agent-Skills-Repo/tree/main/skills/mvf-working-backwards-brief)
- [Direct `SKILL.md`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/mvf-working-backwards-brief/SKILL.md)

## Purpose

`mvf-working-backwards-brief` converts a MyVeloFit project brief into an Amazon-style Working Backwards document with a press release, customer FAQ, and internal FAQ.

## When to use it

Use this skill when you already have enough launch context to describe the customer problem, the solution, the likely audience, and the practical rollout shape.

Good fits include:
- product launch briefs
- feature-positioning drafts
- internal launch narrative exercises
- B2C and B2B announcements that need realistic customer-facing framing

## When not to use it

Do not use this skill for:
- purely technical specifications
- vague concepts without launch context
- short implementation tasks
- roadmap brainstorming without a defined customer problem

## Output Structure

The skill writes in this order:

1. `Press Release`
2. `Customer FAQ`
3. `Internal FAQ`

It is designed to surface missing launch assumptions explicitly instead of hiding uncertainty.

## Included Files

- `SKILL.md`
- `README.md`
- `Install-this-skill.md`
- `mvf-working-backwards-brief.zip`
- `references/working-backwards-template.md`
- `references/company-context.md`
- `references/example-brief-notes.md`
- `assets/source-pdfs/`

## Canonical Runtime Location

- `skills/mvf-working-backwards-brief/SKILL.md`

## Requirements

None for connectors. Provide a MyVeloFit project brief or equivalent launch context.

## Install

[Installation instructions](https://github.com/mcguirems/Agent-Skills-Repo/blob/main/skills/mvf-working-backwards-brief/Install-this-skill.md)

The packaged `.zip` is the preferred download for moving this skill into another LLM or agent environment because it preserves the full folder structure in one file.

## Example requests

- “Turn this project brief into a Working Backwards PR/FAQ.”
- “Draft the press release, customer FAQ, and internal FAQ for this MyVeloFit launch.”
- “Use this brief and call out any missing launch assumptions clearly.”

## Changes

- 2026-06-04 · 1.0.0 — Baseline published skill.
