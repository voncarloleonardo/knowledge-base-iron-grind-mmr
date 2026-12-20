---
okf_version: "0.2"
---

# Index

Directory listing so you can find the right entry without reading everything. Hand-maintained: add one line here whenever you add an entry.
(Landing page: [README.md](/README.md). Pointer that tools auto-load: [AGENTS.md](/AGENTS.md). Format: [OKF v0.2](https://github.com/GoogleCloudPlatform/open-knowledge-format).)

## Before you act — find the rule

| About to… | Read first |
|---|---|
| **Commit, push or merge** | **Don't.** Edit on the current branch and stop; the user does all git saves ([README — Contributing](/README.md)) |
| Build or change an n8n workflow | that workflow's note in the architecture/ list below |
| Add or change an app feature | its products/ note, then the decisions/ list below |
| Recommend an approach / make a design call | scan the decisions/ list below |
| Save something reusable | write a KB entry, not private memory |
| Write or update a KB entry | [README — Entry format](/README.md) + that folder's `_template.md` |

## architecture/ — how the parts fit together
- [System overview](/architecture/system-overview.md) — mobile + desktop apps → one API backend → database; the log-a-workout flow; what's still undecided. Start here.

## gotchas/ — traps not visible in the code
_(none yet)_

## decisions/ — short dated decisions (why this, not that)
- [0001 — One API backend](/decisions/0001-one-api-backend.md) — mobile and desktop apps are clients of one backend that stores data and calculates MMR.
- [0002 — MMR per muscle group](/decisions/0002-mmr-per-muscle-group.md) — MMR = level, one per muscle group; scoring rules still open.
- [0003 — KB repo inside the app folder](/decisions/0003-kb-own-repo-inside-app-folder.md) — KB is its own private repo, cloned in Gym-Workout-App; the app repo ignores it.

## products/ — what the product is and does
- [Iron Grind MMR](/products/iron-grind-mmr.md) — the app overview: logs workouts and turns them into a game-style level-up (MMR); mobile + desktop on one API backend. Start here.

## glossary/ — vocabulary
- [MMR (level)](/glossary/mmr.md) — the user's rating, one per muscle group; MMR and level are the same number.
- [Muscle group](/glossary/muscle-group.md) — a body area with its own MMR; exercises count toward one or more.
- [Exercise (lift)](/glossary/exercise.md) — one movement, e.g. bench press; "lift" means the same.
- [Set and rep](/glossary/set-and-rep.md) — a rep is one repetition; a set is reps done without resting.
- [Routine](/glossary/routine.md) — a reusable plan of exercises with target sets and reps.
- [Workout](/glossary/workout.md) — one session actually done and logged; MMR is calculated from these.

## planning/ — plans and source material (not part of the OKF bundle)
- [planning/README.md](/planning/README.md) — what goes here.
- [planning/BACKLOG.md](/planning/BACKLOG.md) — what's next, one line each.
