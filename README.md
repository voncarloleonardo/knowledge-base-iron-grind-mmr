# Knowledge base — iron-grind-mmr

A knowledge base for **me and my AI agents**: the things worth knowing about this project that the code alone doesn't tell you (how the parts fit, traps, decisions, product context).

- **Format:** loosely follows [Open Knowledge Format (OKF) v0.2](https://github.com/GoogleCloudPlatform/open-knowledge-format): plain markdown files with a small YAML header ("frontmatter") at the top.
- **The git log is the database.** History and freshness come from `git log`, not from a date field you have to remember to update. When did an entry last change: `git log -1 --format='%ci %an' <file>`.
- **Point to code, don't copy it.** Code is the source of truth; copied values go stale. Link to the file that holds a value instead of restating it.
- **Read on a trigger, never all at once.** Agents only auto-load the short pointer ([AGENTS.md](/AGENTS.md)); it tells them when to come read one entry.

**Start here:** [the app overview](/products/iron-grind-mmr.md), then [the system overview](/architecture/system-overview.md) and [the backlog](/planning/BACKLOG.md).

## Structure

```
knowledge-base-iron-grind-mmr/
├── index.md           ← navigation listing (one line per entry)
├── README.md          ← this file
├── AGENTS.md          ← the pointer AI tools auto-load
├── CLAUDE.md          ← one line (`@AGENTS.md`); Claude Code doesn't read AGENTS.md
├── architecture/      ← how the parts fit together (flows, integration seams)
├── gotchas/           ← env/workflow traps not visible in code
├── decisions/         ← short dated decisions (why this, not that)
├── products/          ← product context (what the app is, what it does)
├── glossary/          ← vocabulary
├── planning/          ← plans & source material (NOT part of the OKF bundle)
├── scripts/           ← helper scripts (check-secrets.sh)
└── .githooks/         ← runs check-secrets.sh before every commit
```

Each note folder (`architecture/`, `gotchas/`, `decisions/`, `products/`, `glossary/`) has a `_template.md`. Copy it, rename it, fill it in.

**Two registers, kept separate by folder.** `products/` + `glossary/` are plain-language context; `architecture/` + `gotchas/` + `decisions/` carry technical detail. Link across folders, never restate.

## Entry format (OKF)

```yaml
---
type: architecture        # REQUIRED. architecture | gotcha | decision | product | glossary
title: Short title                                    # recommended
description: one-liner used to decide if this entry is relevant   # recommended
audience: engineering     # engineering | product
related: []               # bundle-relative paths, e.g. /architecture/system-overview.md
---
Body in markdown. State the fact, then "Why" and "How to apply" where useful.
```

- **`type` is the only required field.**
- **Identity is the file path.** Links are bundle-relative: `/folder/file.md`.
- **`index.md` and `log.md` are reserved filenames.** Don't reuse them.
- **One fact per file, short.** Most entries ~15–70 lines; past ~100 is probably two entries.
- **Quote any frontmatter value containing `: `**, e.g. `title: "Workouts: how sets are stored"`. Unquoted, it breaks the YAML.

## Contributing

- **Never put secrets here** (passwords, API keys, tokens). Write where the secret lives, e.g. "stored in n8n credentials", never its value. Enforced by [scripts/check-secrets.sh](/scripts/check-secrets.sh), which runs on every Claude edit made from the Gym-Workout-App folder (the hook lives in its `.claude/settings.json`) and on every commit, once the git hook is set up.
- **After cloning the repo, turn on the commit check once:** `git config core.hooksPath .githooks` (run in this folder).
- **Work on a branch per topic** (e.g. `feature/initial-decisions`), never directly on `main`. Update the entry as part of the change it describes.
- **Only I commit, push and merge.** AI agents edit files and stop; they never run `git commit`, `git push` or `git merge`.
- **The 30-minute rule:** if figuring something out cost more than half an hour, write one entry before moving on.
- **Add a line to [index.md](/index.md)** for every new entry.
- **Delete what nobody reads.** An entry not consulted in a few months goes.
