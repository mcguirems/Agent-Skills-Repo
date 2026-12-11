#!/usr/bin/env python3
"""Build the agent indexes from the published skill pages."""

import argparse
import json
import re
import sys
from datetime import date
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
CONTENT = ROOT / "docs" / "skills"
SITE = "https://juarez-agent-skills-repo-mike-mcguire.flowershow.me"
REPOSITORY = "https://github.com/mcguirems/Agent-Skills-Repo"
RAW = "https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main"
AUDIENCES = {
    "general": "General skills",
    "myvelofit": "MyVeloFit skills",
    "personal": "Personal skills",
}
LIST_FIELDS = ("works_with", "requires")
PAGE_FIELDS = ("title", "description", "skill", "version", "updated", "audience", *LIST_FIELDS, "status")
TOKEN = re.compile(r"[a-z0-9]+(?:[-_][a-z0-9]+)*")
VERSION = re.compile(
    r"(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)"
    r"(?:-(?:0|[1-9]\d*|\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\.(?:0|[1-9]\d*|\d*[a-zA-Z-][0-9a-zA-Z-]*))*)?"
    r"(?:\+[0-9a-zA-Z-]+(?:\.[0-9a-zA-Z-]+)*)?"
)


def scalar(raw):
    """Read the single-line YAML scalars used in the index front matter."""
    value = raw.strip()
    if value.startswith('"'):
        value, end = json.JSONDecoder().raw_decode(value)
        remainder = raw.strip()[end:].strip()
    elif value.startswith("'"):
        match = re.match(r"'((?:[^']|'')*)'", value)
        if not match:
            raise ValueError("unterminated single-quoted value")
        value, remainder = match[1].replace("''", "'"), value[match.end():].strip()
    else:
        return re.split(r"(?:^|\s+)#", value, maxsplit=1)[0].rstrip()
    if remainder and not remainder.startswith("#"):
        raise ValueError("unexpected text after quoted value")
    return value


def front_matter(path, required):
    if not path.is_file():
        raise ValueError(f"{path.relative_to(ROOT)} is missing")
    lines = path.read_text(encoding="utf-8").splitlines()
    label = path.relative_to(ROOT)
    if not lines or lines[0] != "---" or "---" not in lines[1:]:
        raise ValueError(f"{label}: expected YAML front matter")
    fields = {}
    for line in lines[1:lines.index("---", 1)]:
        key, colon, raw = line.partition(":")
        if not colon or key not in required:
            continue
        if key in fields:
            raise ValueError(f"{label}: duplicate field {key}")
        try:
            value = scalar(raw)
            if key in LIST_FIELDS:
                if not (value.startswith("[") and value.endswith("]")):
                    raise ValueError("expected an inline list, e.g. [codex, claude] or []")
                value = [scalar(item) for item in value[1:-1].split(",")] if value[1:-1].strip() else []
                if not all(TOKEN.fullmatch(item) for item in value):
                    raise ValueError("expected lowercase names separated by commas")
            elif not value or re.match(r"last updated\b", value, re.IGNORECASE):
                raise ValueError("provide a value instead of a blank or Last updated label")
        except ValueError as error:
            raise ValueError(f"{label}: {key}: {error}") from error
        fields[key] = value
    missing = [key for key in required if key not in fields]
    if missing:
        raise ValueError(f"{label}: missing required field(s): {', '.join(missing)}")
    return fields


def load_skills():
    skills = []
    for runtime_path in sorted((ROOT / "skills").glob("*/SKILL.md")):
        slug = runtime_path.parent.name
        runtime = front_matter(runtime_path, ("name", "description"))
        page_path = CONTENT / f"{slug}.md"
        page = front_matter(page_path, PAGE_FIELDS)
        label = page_path.relative_to(ROOT)
        if not TOKEN.fullmatch(slug) or slug != runtime["name"] or slug != page["skill"]:
            raise ValueError(
                f"{label}: folder {slug!r}, SKILL.md name {runtime['name']!r}, "
                f"and page skill {page['skill']!r} must match"
            )
        if page["audience"] not in AUDIENCES:
            raise ValueError(f"{label}: audience must be general, myvelofit, or personal")
        if not page["works_with"]:
            raise ValueError(f"{label}: works_with must name at least one agent")
        if not VERSION.fullmatch(page["version"]):
            raise ValueError(f"{label}: version must be semantic (e.g. 1.0.0)")
        try:
            if date.fromisoformat(page["updated"]).isoformat() != page["updated"]:
                raise ValueError
        except ValueError:
            raise ValueError(f"{label}: updated must be a valid YYYY-MM-DD date") from None

        skill = {"name": slug, **{key: value for key, value in page.items() if key != "skill"}}
        subpath = f"skills/{slug}"
        skill.update(page=f"{SITE}/{slug}", skill_md=f"{RAW}/{subpath}/SKILL.md")
        for key, filename, base in (
            ("zip", f"{slug}.zip", RAW),
            ("install", "Install-this-skill.md", f"{REPOSITORY}/blob/main"),
        ):
            if (runtime_path.parent / filename).is_file():
                skill[key] = f"{base}/{subpath}/{filename}"
            else:
                print(f"{slug}: no {filename}; omitted {key} link", file=sys.stderr)
        skills.append(skill)
    rank = {audience: index for index, audience in enumerate(AUDIENCES)}
    return sorted(skills, key=lambda skill: (rank[skill["audience"]], skill["title"].casefold(), skill["name"]))


def render_llms(skills):
    sections = [
        "# Juarez Agent Skills Repo",
        '> Installable agent skills (SKILL.md format) for Codex and Claude. '
        'Each skill has a SKILL.md, with a ZIP and install notes where available. '
        'Skills marked "general" can be used by anyone; others need MyVeloFit or personal access.',
    ]
    for audience, heading in AUDIENCES.items():
        entries = []
        for skill in skills:
            if skill["audience"] != audience:
                continue
            download = f"ZIP: {skill['zip']}" if "zip" in skill else "ZIP unavailable"
            entries.append(
                f"- [{skill['title']}]({skill['page']}): {skill['description']} "
                f"— SKILL.md: {skill['skill_md']} · {download}"
            )
        sections.append(f"## {heading}\n\n" + "\n".join(entries))
    sections.append(
        f"## Optional\n\n- [skills.json]({SITE}/skills.json): Machine-readable index of all skills"
        f"\n- [GitHub copy of llms.txt]({RAW}/docs/skills/llms.txt): Plain-text fallback for the agent index"
        f"\n- [GitHub copy of skills.json]({RAW}/docs/skills/skills.json): JSON fallback for the machine-readable index"
        f"\n- [Repository]({REPOSITORY})"
    )
    return "\n\n".join(sections) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="fail if either index would change")
    args = parser.parse_args()
    try:
        skills = load_skills()
        if not skills:
            raise ValueError("no skill manifests found under skills/*/SKILL.md")
        index = {
            "generated": max(skill["updated"] for skill in skills),
            "site": SITE,
            "repository": REPOSITORY,
            "skills": skills,
        }
        outputs = {
            "llms.txt": render_llms(skills),
            "skills.json": json.dumps(index, ensure_ascii=False, indent=2) + "\n",
        }
        stale = []
        for filename, contents in outputs.items():
            path = CONTENT / filename
            encoded = contents.encode("utf-8")
            if args.check:
                if not path.is_file() or path.read_bytes() != encoded:
                    stale.append(str(path.relative_to(ROOT)))
            else:
                path.write_bytes(encoded)
        if stale:
            raise ValueError(f"stale or missing {', '.join(stale)}; run python3 scripts/build_agent_index.py")
    except (OSError, ValueError) as error:
        print(f"Agent index: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
