#!/usr/bin/env bash
# Bump the plugin version on dev and open a pull request into main.
# Usage: scripts/release.sh [patch|minor|major] [--dry-run]
# Run it on the dev branch with a clean working tree (commit your changes first).
set -euo pipefail
cd "$(dirname "$0")/.."

BUMP="patch"; DRY=0
for a in "$@"; do
  case "$a" in
    patch|minor|major) BUMP="$a" ;;
    --dry-run) DRY=1 ;;
    *) echo "usage: $0 [patch|minor|major] [--dry-run]"; exit 2 ;;
  esac
done

HEAD_BRANCH="${RELEASE_BRANCH:-dev}"
BASE_BRANCH="${BASE_BRANCH:-main}"
FILE=".claude-plugin/plugin.json"

[ "$(git rev-parse --abbrev-ref HEAD)" = "$HEAD_BRANCH" ] || { echo "Switch to $HEAD_BRANCH first."; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "Working tree not clean. Commit or stash first."; exit 1; }

OLD=$(python3 -c "import json;print(json.load(open('$FILE'))['version'])")
NEW=$(python3 - "$FILE" "$BUMP" <<'PY'
import json, re, sys
path, bump = sys.argv[1], sys.argv[2]
d = json.load(open(path))
m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", d["version"])
if not m: sys.exit("version must look like 1.2.3")
a, b, c = map(int, m.groups())
a, b, c = (a + 1, 0, 0) if bump == "major" else (a, b + 1, 0) if bump == "minor" else (a, b, c + 1)
d["version"] = f"{a}.{b}.{c}"
with open(path, "w") as f:
    json.dump(d, f, indent=2); f.write("\n")
print(d["version"])
PY
)
echo "Version: $OLD -> $NEW ($BUMP)"

if [ "$DRY" = 1 ]; then
  git checkout -- "$FILE"
  echo "Dry run: nothing committed, file restored."
  exit 0
fi

git add "$FILE"
git commit -m "chore: release v$NEW"
git push -u origin "$HEAD_BRANCH"

BODY="Release v$NEW

Changes since $BASE_BRANCH:
$(git log --oneline "origin/$BASE_BRANCH..HEAD" 2>/dev/null | sed 's/^/- /')

Checklist (see docs/PUBLISHING.md):
- [ ] Tested from $HEAD_BRANCH
- [ ] Version bumped (done by script)
- [ ] After merge: update public GPT, tell users the update commands"

SLUG=$(git remote get-url origin | sed -E 's#(git@github.com:|https://github.com/)##; s#\.git$##')
if command -v gh >/dev/null 2>&1; then
  EXISTING=$(gh pr list --head "$HEAD_BRANCH" --base "$BASE_BRANCH" --json url -q '.[0].url' 2>/dev/null || true)
  if [ -n "$EXISTING" ]; then
    echo "PR already open (updated by the push): $EXISTING"
  else
    gh pr create --base "$BASE_BRANCH" --head "$HEAD_BRANCH" --title "Release v$NEW" --body "$BODY"
  fi
else
  echo "gh not installed. Open the PR here:"
  echo "https://github.com/$SLUG/compare/$BASE_BRANCH...$HEAD_BRANCH?expand=1"
fi
echo "Merge the PR, then users update (see docs/PUBLISHING.md)."
