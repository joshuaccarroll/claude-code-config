#!/usr/bin/env bash
# Symlinks the rules and output style into ~/.claude so `git pull` updates them.
# Never overwrites a real file. CLAUDE.md is left alone; see the printed steps.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${CLAUDE_HOME:-$HOME/.claude}"

mkdir -p "$DEST/rules" "$DEST/output-styles"

link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "skipped, real file already there: $2"
    return
  fi
  ln -sfn "$1" "$2"
  echo "linked: $2"
}

for f in "$REPO"/rules/*.md; do
  link "$f" "$DEST/rules/$(basename "$f")"
done
link "$REPO/output-styles/get-to-the-point.md" "$DEST/output-styles/get-to-the-point.md"

cat <<EOF

Two steps left, both manual.

1. Turn on the output style. Run /config and pick "get-to-the-point", or add this
   to $DEST/settings.json:

       "outputStyle": "get-to-the-point"

2. Add the CLAUDE.md instructions. Either append them:

       cat "$REPO/CLAUDE.md" >> "$DEST/CLAUDE.md"

   or import them, which keeps them updating with the repo, by adding this line
   to $DEST/CLAUDE.md:

       @$REPO/CLAUDE.md

Then run /clear. The output style loads at session start.
EOF
