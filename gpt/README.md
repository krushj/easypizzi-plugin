# GPT version

Two ways to use easypizzi with OpenAI tools.

## A. Custom GPT (ChatGPT)
1. ChatGPT > Explore GPTs > Create > Configure.
2. Name: EasyPizzi. Paste `instructions.md` into Instructions (under the 8,000 character limit; check the builder counter).
3. Upload the 5 files in `knowledge/` (the references merged, because a GPT searches uploaded files rather than following folder links).
4. Capabilities: turn on Web Search (needed for research and current YouTube rules). Leave image generation off (the spec excludes it) unless you want thumbnail mockups.
5. Add `starters.md` lines as conversation starters.
6. Keep your own `creator-profile.md` and upload or paste it at the start of a chat. A GPT cannot write files; it cannot guarantee memory.

## B. Codex / agents that read AGENTS.md or SKILL.md
Use the repo root `AGENTS.md` (points to the skills) or copy `skills/easypizzi` and `skills/adversarial-auditor` into the agent's skills folder.

## Rebuilding the knowledge files
They are concatenations of `skills/*/references` and templates, so regenerate them after editing the skills.
