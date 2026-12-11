---
title: MVF SVG Icon Converter
description: "Normalize an SVG and export its default and eight MyVeloFit brand-color variants."
skill: svg-icon-converter
version: 1.0.0
updated: 2026-10-02
audience: myvelofit
works_with: [codex]
requires: [python-3]
status: active
---

# MVF SVG Icon Converter

## Source

- [Download the installable `.zip`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/svg-icon-converter/svg-icon-converter.zip)
- [Download the skill source on GitHub](https://github.com/mcguirems/Agent-Skills-Repo/tree/main/skills/svg-icon-converter)
- [Direct `SKILL.md`](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/skills/svg-icon-converter/SKILL.md)

## Purpose

`svg-icon-converter` normalizes an uploaded or pasted SVG, preserves its geometry, and exports a ZIP containing a black default plus eight MyVeloFit brand-color variants.

## When to use it

Use this skill when you need to:

- convert a filled or outline SVG to the MyVeloFit format
- remove inconsistent inline color styling
- create the complete nine-file brand-color set
- receive the finished variants in one validated ZIP

## When not to use it

Do not use this skill for raster images or SVGs that rely on unsupported features such as gradients, masks, clipping elements, embedded images, text, or advanced CSS. Those files require case-specific review.

## Output

The skill produces exactly nine SVG files:

1. one black default using `#000000`
2. eight variants using the documented MyVeloFit brand colors

The bundled Python converter verifies filenames, XML declarations, colors, and ZIP contents before completion.

## Included Files

- `SKILL.md`
- `README.md`
- `Install-this-skill.md`
- `agents/openai.yaml`
- `scripts/convert_svg.py`
- `references/conversion-rules.md`
- filled and outline SVG examples
- user and team instructions
- `svg-icon-converter.zip`

## Requirements

Python 3 for the bundled SVG converter and access to the source SVG.

## Install

[Installation instructions](https://github.com/mcguirems/Agent-Skills-Repo/blob/main/skills/svg-icon-converter/Install-this-skill.md)

The ZIP is the preferred installation artifact. It expands into one top-level `svg-icon-converter/` folder and includes the converter script and all required public references.

## Example requests

- “Use `$svg-icon-converter` to convert this SVG.”
- “Create all nine MVF color variants from this icon.”
- “Normalize this outline SVG without changing its geometry.”

## Changes

- 2026-10-02 · 1.0.0 — Baseline published skill.
