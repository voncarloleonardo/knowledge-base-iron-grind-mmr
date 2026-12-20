---
title: Backlog — what's next
description: one line per active effort, pointing at its planning doc. Not a spec; the planning doc is.
audience: engineering
related: [/planning/README.md]
---

# Backlog

One line each: **status** — what it is → [planning doc](/planning/...). Statuses: **to decide**, **planned**, **in progress**, **done** (then delete the line), **later**.
When a "to decide" item is decided, record it as an ADR in `decisions/` and delete the line here.

## To decide (in order: each one unblocks the next)
1. **to decide** — Backend language and framework. Blocks all building. See [system overview](/architecture/system-overview.md).
2. **to decide** — Database. Usually follows from the backend choice.
3. **to decide** — What the mobile and desktop apps are built with (one shared framework or two).
4. **to decide** — How users sign in.
5. **to decide** — Scoring rules: the list of muscle groups, how much each exercise counts toward each, whether MMR can go down, whether there's an overall MMR. See [ADR 0002](/decisions/0002-mmr-per-muscle-group.md). Can be worked out alongside 1–4.
6. **to decide** — Offline logging: can the apps log without internet and sync later?
7. **to decide** — Where n8n fits in (e.g. reminders, weekly summaries).

## Later
- **later** — Leaderboard: rank users by MMR per muscle group.
