---
type: decision
title: "ADR 0001 — One API backend shared by the mobile and desktop apps"
description: Both apps are clients of a single API backend that stores the data and does the analysis; no logic or storage lives only in one app
audience: engineering
related: [/products/iron-grind-mmr.md, /glossary/mmr.md]
---

# ADR 0001 — One API backend shared by the mobile and desktop apps

**Status:** accepted · **Date:** 2026-12-20

## Context
Iron Grind MMR will have a mobile app and a desktop app. Users expect the same routines, workouts and MMR on both, and a leaderboard needs everyone's data in one place.

## Decision
Build one **API backend** (a server the apps talk to over the internet). It owns:
- storing users, routines and workouts
- the analysis that calculates [MMR](/glossary/mmr.md)

The mobile and desktop apps are **clients**: they show data and send what the user logs, but don't calculate MMR themselves.

## Alternatives
- **Each app stores its own data.** Simpler at first, but nothing syncs between devices and a leaderboard is impossible.
- **Each app calculates MMR itself.** Two copies of the scoring rules that can drift apart and give different numbers.

## Consequences
- Scoring rules live in one place, so both apps always agree.
- The apps need an internet connection to sync (offline logging is a later question).
- The backend must be built and hosted before either app is fully useful.
- Which language, framework and database the backend uses is still open.
