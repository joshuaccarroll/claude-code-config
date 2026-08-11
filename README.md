# claude-code-config

An opinionated Claude Code setup: one output style, three rules, and a four-line CLAUDE.md.

Each rule states a trigger the model can check on its own instead of a judgment call. "Rewrite anything that needs a second read" gives it nothing to test against, so `share-out-prose.md` names five measurable things instead.

## What is in here

| File | What it does |
| --- | --- |
| `output-styles/get-to-the-point.md` | Decision on line 1, skimmable structure, hard length caps. Governs replies in the session. |
| `rules/scope.md` | Smallest diff that ships. Names who owns scope and what needs permission. |
| `rules/code-comments.md` | Comment the constraint, not the line. |
| `rules/share-out-prose.md` | Text that leaves the session: pull requests, commits, tickets, docs. |
| `CLAUDE.md` | Ask before anything hard to undo. Ask instead of guessing. Say where a plan file was saved. |

Only one output style can be active at a time, so `get-to-the-point` takes that slot and everything else is a rule.

## Install

```sh
git clone https://github.com/joshuaccarroll/claude-code-config.git ~/code/claude-code-config
~/code/claude-code-config/install.sh
```

The script symlinks the rules and the output style into `~/.claude`, so `git pull` updates them everywhere. It skips any real file already sitting at one of those paths.

Two steps it leaves to you, both printed when it finishes:

1. Add `"outputStyle": "get-to-the-point"` to `~/.claude/settings.json`, or run `/config`.
2. Append `CLAUDE.md` to your own, or import it with `@~/code/claude-code-config/CLAUDE.md`.

Then run `/clear`. The output style loads at session start.

## Where things land

```
~/.claude/
├── CLAUDE.md                # append, or import with @path
├── settings.json            # "outputStyle": "get-to-the-point"
├── rules/
│   ├── code-comments.md
│   ├── scope.md
│   └── share-out-prose.md
└── output-styles/
    └── get-to-the-point.md
```

Everything in `~/.claude/rules/` loads at launch for every project, with no import line needed. Project rules in `.claude/rules/` load after these.

## Uninstall

```sh
rm ~/.claude/rules/{code-comments,scope,share-out-prose}.md
rm ~/.claude/output-styles/get-to-the-point.md
```

Then drop the `outputStyle` key and whatever you added to `CLAUDE.md`.

## Changing it

The length caps in section 3 of the output style are the most personal part. Change those numbers first.

`get-to-the-point.md` sets `keep-coding-instructions: true`, which keeps Claude Code's built-in software engineering instructions. Remove it only if you want Claude to stop acting like a software engineer.
