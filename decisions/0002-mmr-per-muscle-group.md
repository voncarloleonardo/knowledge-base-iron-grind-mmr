---
type: decision
title: "ADR 0002 — MMR is the level, rated per muscle group"
description: One number called MMR (= level) per muscle group, like MMO skill trees; scoring rules still open
audience: engineering
related: [/glossary/mmr.md, /glossary/muscle-group.md, /products/iron-grind-mmr.md]
---

# ADR 0002 — MMR is the level, rated per muscle group

**Status:** accepted · **Date:** 2026-12-20

## Context
The app's core idea is an MMO-style level-up from logged workouts, with a leaderboard later. We had to choose whether "level" and "MMR" are separate numbers, and what a rating is measured on.

## Decision
- **MMR and level are the same number.** Use "MMR" in code and notes.
- A user has **one MMR per [muscle group](/glossary/muscle-group.md)** (chest, back, legs…), like skill trees in an MMO.

## Alternatives
- **Separate level and MMR:** a level that only rises, plus a rating that can fall. Not chosen; the trade-off is two numbers to explain and keep in sync.
- **One overall rating:** simpler, but hides which body areas are improving.
- **One rating per exercise:** very detailed, but too many numbers to show and rank.

## Consequences
- Every [exercise](/glossary/exercise.md) needs to know which muscle groups it trains.
- The leaderboard ranks per muscle group (an overall ranking would need a separate rule).
- Still open: the list of muscle groups, how much each exercise counts toward each, whether MMR can go down, and whether there's an overall MMR.
