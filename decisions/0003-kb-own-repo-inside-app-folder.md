---
type: decision
title: "ADR 0003 — The knowledge base is its own repo, cloned inside the app folder"
description: KB lives in its own private GitHub repo, cloned at Gym-Workout-App/knowledge-base-iron-grind-mmr; the app repo ignores it
audience: engineering
related: [/README.md, /AGENTS.md]
---

# ADR 0003 — The knowledge base is its own repo, cloned inside the app folder

**Status:** accepted · **Date:** 2026-12-20

## Context
The project needs a knowledge base for me and AI agents. It could live inside the app's repo or in a repo of its own.

## Decision
- The KB is its own private GitHub repo: `voncarloleonardo/knowledge-base-iron-grind-mmr`.
- It's cloned **inside** the app folder, at `Gym-Workout-App/knowledge-base-iron-grind-mmr/`, so Claude finds it from the app folder.
- The app repo's `.gitignore` lists the KB folder, so the two repos never track each other's files.

## Alternatives
- **KB as a normal folder in the app repo.** One repo, simpler; but the KB couldn't be shared or kept on its own.
- **KB next to the app folder** (the ContentHouse layout). Clean separation, but Claude needs extra folder access to read it.

## Consequences
- Two repos to commit and push separately.
- After a fresh clone, turn on the commit check again: `git config core.hooksPath .githooks`.
