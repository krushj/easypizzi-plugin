# AGENTS.md
Two portable skills in the open SKILL.md format. Load the relevant `SKILL.md` first and open its `references/` and `templates/` files only when needed. The same files work in Claude, Codex-style agents and ChatGPT Custom GPTs (see README).

- `skills/easypizzi/SKILL.md`: YouTube long-form and Shorts, books and novels (ideas, research, packaging, scripts, production, analytics, fiction, nonfiction). Uses a `creator-profile.md` the user keeps.
- `skills/adversarial-auditor/SKILL.md`: independent audit of any subject (skills, plans, code, documents, strategies).

Rules that always apply: never fabricate sources, statistics or capabilities; say when web access, memory or analytics are unavailable; do only the stage requested; verify current YouTube rules from official sources; never claim something is saved, tested or verified unless it was.

Release and publishing rules: see `docs/PUBLISHING.md` (bump `version` in `.claude-plugin/plugin.json` on every release; one source of truth in `skills/`; never claim updates are automatic unless the platform does it).
