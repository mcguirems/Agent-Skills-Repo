# Agent Skills Repo

- `skills/<slug>/` is the installable skill. Its `SKILL.md` is canonical for runtime behavior. Keep its front matter limited to `name` and `description`.
- `docs/` holds human-facing pages. Flowershow publishes `docs/skills/` as the site root.
- `scripts/build_agent_index.py` generates `docs/skills/llms.txt` and `docs/skills/skills.json`. Edit the source pages and rerun the script when the indexes change. The JSON date is the most recent indexed `updated` date, so unchanged inputs produce the same output on any day.
- Ignore `archive/` when discovering, installing, or publishing skills. It holds historical material.

## Discover and install

Each skill page links to its source folder, ZIP, canonical `SKILL.md`, and `Install-this-skill.md`. Check its audience and requirements before installing. [Skill catalogue](docs/skills/index.md) · [Agent index](https://juarez-agent-skills-repo-mike-mcguire.flowershow.me/llms.txt) ([GitHub copy](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/docs/skills/llms.txt)) · [Machine-readable index](https://juarez-agent-skills-repo-mike-mcguire.flowershow.me/skills.json) ([GitHub copy](https://raw.githubusercontent.com/mcguirems/Agent-Skills-Repo/main/docs/skills/skills.json))

- **Codex:** Follow the skill's `Install-this-skill.md`. Keep the full extracted folder in `~/.agents/skills/` or the project's `.agents/skills/`.
- **Claude:** Follow the same per-skill guide. Upload the ZIP in a Claude client that supports custom skills, or use the configured skills directory in a local file-based environment. Match the skill's runtime requirements to the client.

## Publishing checklist

1. Match the folder slug, the `SKILL.md` name, and the public page's `skill` field. Fill in the page's `title`, real one-line `description`, `skill`, `version`, `updated`, `audience`, `works_with`, `requires`, and `status`.
2. Start new skills at `1.0.0`. For a revision, bump the semantic version and set `updated` to the release date. Add one dated line at the top of `## Changes`.
3. Rebuild the ZIP with one top-level `<slug>/` folder and verify its install files. Update the matching audience group on the [catalogue](docs/skills/index.md).
4. Run `python3 scripts/build_agent_index.py` and `python3 scripts/build_agent_index.py --check`. Include both generated indexes in the release diff.
5. Review the diff before publishing. After the Git-backed Flowershow site syncs, verify the home page, skill page, both index URLs, and download links.
