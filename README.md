# easypizzi-plugin
To build an AI-powered creative specialist that helps creators discover great ideas, research them deeply, select compelling topics, and transform them into engaging YouTube videos, Shorts, books and novels. It should understand each creator's unique preferences, develop their creative vision, produce natural, high-quality content.

## Release commands

Setup (once):
1. `gh repo create krushj/easypizzi-plugin-dev --private` (private working repo)
2. `cd /Users/krushna/Personal/easypizzi-plugin`
3. `git remote rename origin public` (public repo)
4. `git remote add origin git@github.com:krushj/easypizzi-plugin-dev.git`
5. `git push -u origin dev`
6. `git push origin main`
7. `git push public --delete dev` (keep `dev` off the public repo)
8. `git remote -v` (check: `origin` = dev repo, `public` = public repo)

Each release:
1. Commit your changes on `dev`.
2. `scripts/release.sh` (patch), `scripts/release.sh minor` or `scripts/release.sh major`. Add `--dry-run` to preview. It bumps the version, pushes `dev` and opens a PR into `main` in the private repo.
3. Merge the PR on GitHub.
4. `git checkout main`
5. `git pull origin main`
6. `git push public main` (publish only `main`)
7. `git checkout dev`

One plugin, two portable skills (open `SKILL.md` format). The same files are used everywhere: no separate per-platform copies.

| Skill | What it does |
|---|---|
| `easypizzi` | YouTube long-form and Shorts: ideas, research, topic selection, titles, thumbnails, descriptions, scripts, production packages, performance review. Books: fiction (with Story Bible) and nonfiction. Remembers your Creator Profile. |
| `adversarial-auditor` | Reviews anything (a skill, plan, script, strategy, code) and returns prioritized findings, root causes, roadmap and a readiness verdict. |

## Layout
```
.claude-plugin/plugin.json, marketplace.json
AGENTS.md
skills/
  easypizzi/          SKILL.md, references/01..12, templates/
  adversarial-auditor/ SKILL.md, references/
```

## Use it
- **Claude Code:** `/plugin marketplace add krushj/easypizzi-plugin` (or the local folder path), then `/plugin install easypizzi@easypizzi`.
- **Claude app / claude.ai:** zip a skill folder (`skills/easypizzi`) and upload it as a skill, or upload the plugin file.
- **ChatGPT Custom GPT (one per skill):** Instructions = the body of that skill's `SKILL.md` (everything after the `---` header; the easypizzi one is about 7,000 characters, under the 8,000 limit I believe applies, so check the builder counter). Knowledge = every file in that skill's `references/` and `templates/` (14 files for easypizzi, 3 for the auditor, under the 20-file limit). Turn on Web Search.
- **Other agents:** copy the skill folders into the agent's skills folder, or point it at `AGENTS.md`.

## Day-to-day
Copy `skills/easypizzi/templates/creator-profile.md` to your project as `creator-profile.md`, fill it in, and give it to the agent at the start of a session. Ask at any stage: "20 video ideas about X", "find a current topic about Y with sources", "title and description for this", "write a 12-minute script", "3 Shorts from this video", "review these analytics", "start a fantasy novel", "audit this".

## Limits
- Memory depends on the host; the profile file is the portable fallback. A GPT cannot write files.
- Live research needs web search. Without it the skill says so and marks claims unverified.
- YouTube rules are re-checked at use time (`references/04`, dated notes checked 2026-12-05).
- Not yet run against the acceptance tests in the spec, and not yet tested inside ChatGPT.

## Publishing and updates
See `docs/PUBLISHING.md` for how to distribute through Claude and ChatGPT, how updates reach users, and the release checklist.
