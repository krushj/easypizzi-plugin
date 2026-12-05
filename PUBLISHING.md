# Publishing and updating rules
> **Release:** on `dev`, commit your changes, then run `scripts/release.sh` (patch), `scripts/release.sh minor` or `scripts/release.sh major`. It bumps the version, pushes `dev` and opens a PR into `main`. Add `--dry-run` to preview.

Researched 2026-12-05 from official Anthropic and OpenAI pages. Both platforms change often: re-check the linked pages before submitting.

## Release rules (always)
1. Keep one source of truth: `skills/`. No per-platform copies.
2. Bump `version` in `.claude-plugin/plugin.json` on every release (semver). Users only see an update when the version changes.
3. No secrets, tokens or personal data in any file.
4. Keep the repo public if people install straight from GitHub.
5. Name must not contain reserved words such as "claude" or "anthropic" for directory submission, and not be generic (like "test-plugin").
6. Before each release: check every file referenced from each `SKILL.md` exists, then run the `adversarial-auditor` skill on the change.
7. Never claim in docs that an update is automatic unless the platform does it (see below).

## Claude
| Route | How people get it | Updates |
|---|---|---|
| Your own marketplace (this repo) | `/plugin marketplace add krushj/easypizzi-plugin`, then `/plugin install easypizzi@easypizzi` | You push. Users run `/plugin marketplace update easypizzi` or turn on marketplace auto-update (off by default for third-party marketplaces). Restart or `/reload-plugins` to apply. |
| Anthropic plugin directory | Submit a plugin bundle (GitHub repo) at https://claude.ai/directory/manage. Paid Claude plan required. Anthropic reviews and scans each submission. | After publishing, pushes to your GitHub repo are said to be picked up automatically. Verify the exact behaviour in the docs below. |
| Team/Enterprise organization | Admins upload or provision skills in Organization settings > Plugins & skills; members can share skills if enabled | Admin or sharer uploads the new version. |
| Single user upload (zip or .plugin) | Customize > Skills upload | Never automatic. Re-upload. |

Docs: https://claude.com/docs/directory/publish · https://claude.com/docs/plugins/submit · https://code.claude.com/docs/en/plugin-marketplaces · https://support.claude.com/en/articles/13119606

## ChatGPT / OpenAI
| Route | How people get it | Updates |
|---|---|---|
| Custom GPT with share link | You build it with the instructions (SKILL.md body) and knowledge files (references/, templates/); share the link | Edit your GPT once; people using the link get the change. Not verified in this research: confirm in ChatGPT. |
| ChatGPT directory | Apps are now submitted as plugins; a plugin can be skills-only. Submit a ZIP in the plugin submission portal on the OpenAI Platform, resolve automated findings, pass review, then choose when to publish. Publisher organization verification applies. | Resubmit new versions; one version is reviewed at a time. |

Docs: https://learn.chatgpt.com/docs/submit-plugins · https://developers.openai.com/apps-sdk/deploy/submission · https://developers.openai.com/apps-sdk/app-submission-guidelines
Note: older write-ups say the directory is only for MCP apps. Current OpenAI docs list skills-only plugins as submittable, so this repo's skills may qualify. Check the skills requirements page before submitting.

## Release checklist
- [ ] Skills changed and tested on a real prompt
- [ ] `version` bumped in `.claude-plugin/plugin.json`
- [ ] `git push` to `main`
- [ ] Users told how to update (table above)
- [ ] If listed in a directory: resubmit or confirm the sync

## Release script
On `dev`, with changes committed: `scripts/release.sh [patch|minor|major]` (default patch). It bumps `version` in `.claude-plugin/plugin.json`, commits, pushes `dev` and opens a pull request into `main` (uses the GitHub CLI `gh` if installed, otherwise prints the compare link). Merge the PR to release. Add `--dry-run` to preview the new version without committing.
