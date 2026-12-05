<<<<<<< HEAD
# easypizzi-plugin
To build an AI-powered creative specialist that helps creators discover great ideas, research them deeply, select compelling topics, and transform them into engaging YouTube videos, Shorts, books and novels. It should understand each creator's unique preferences, develop their creative vision, produce natural, high-quality content.
=======
# easypizzi

One plugin, two portable skills (open `SKILL.md` format).

| Skill | What it does |
|---|---|
| `easypizzi` | YouTube long-form and Shorts: ideas, research, topic selection, titles, thumbnails, descriptions, scripts, production packages, performance review. Books: fiction (with Story Bible) and nonfiction. Remembers your Creator Profile. |
| `adversarial-auditor` | Reviews anything (a skill, plan, script, strategy, code) and returns prioritized findings, root causes, roadmap and a readiness verdict. Use it to audit `easypizzi` itself. |

## Layout
```
.claude-plugin/plugin.json
.claude-plugin/marketplace.json
skills/
  easypizzi/
    SKILL.md                 router + rules (read first)
    references/01..12        detailed workflows, loaded only when needed
    templates/               creator-profile.md, story-bible.md
  adversarial-auditor/
    SKILL.md
    references/              taxonomy, tests, report template
```

## Use it
- **Claude Code:** `/plugin marketplace add /Users/krushna/Personal/easypizzi-plugin` then `/plugin install easypizzi@easypizzi`.
- **Claude app / claude.ai:** zip a skill folder (e.g. `skills/easypizzi`) and upload it under Settings, Skills.
- **Any other agent that reads `SKILL.md` skills:** copy `skills/easypizzi` and/or `skills/adversarial-auditor` into that agent's skills folder. For agents without skill support, paste `SKILL.md` as the system or project instructions and let it open the `references/` files on request.
- **ChatGPT (Custom GPT) or Codex:** see `gpt/README.md` and the root `AGENTS.md`.

## Day-to-day
- First time: copy `skills/easypizzi/templates/creator-profile.md` to your working folder as `creator-profile.md` and fill in what you know. Keep it with each channel or book project.
- Say what you want at any stage: "20 video ideas about X", "find a current topic about Y with sources", "title and description for this", "write a 12-minute script", "make 3 Shorts from this video", "review these analytics", "start a fantasy novel".
- "Audit this" / "stress-test this" / "verify the fixes" invokes the auditor.

## Limits
- Persistent memory depends on the host; the profile file is the portable fallback.
- Live research needs a host with web search. Without it, the skill says so and marks claims unverified.
- YouTube rules are re-checked at use time (see `references/04`); the dated notes there were checked on 2026-12-05.
- Not yet run against the acceptance tests in the spec. Start with the Phase 1 tests and send back what fails.
>>>>>>> 0a28a87 (Initial commit: easypizzi plugin (skill, auditor, GPT version))
