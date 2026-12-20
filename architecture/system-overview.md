---
type: architecture
title: System overview
description: The three parts (mobile app, desktop app, API backend + database) and how they talk; technology choices still open
audience: engineering
related: [/decisions/0001-one-api-backend.md, /decisions/0002-mmr-per-muscle-group.md, /products/iron-grind-mmr.md]
---

# System overview

Start here before any other architecture note. Nothing is built yet; this is the shape [ADR 0001](/decisions/0001-one-api-backend.md) sets.

```
 Mobile app ──┐
              ├──  API backend  ──  Database
Desktop app ──┘        │
                       └── n8n (role not decided)
```

## The parts
- **Mobile app** and **desktop app**: clients. They show routines, workouts and MMR, and send what the user logs. They don't calculate MMR.
- **API backend**: the server both apps call over the internet. It checks requests, stores data and runs the analysis that calculates [MMR](/glossary/mmr.md) per [muscle group](/glossary/muscle-group.md).
- **Database**: where the backend keeps users, [routines](/glossary/routine.md), [workouts](/glossary/workout.md) and MMR. Only the backend talks to it.
- **n8n**: not decided. It would connect to the backend, not to the apps directly.

## The main flow: logging a workout
1. The user logs a [workout](/glossary/workout.md) in either app.
2. The app sends it to the API backend.
3. The backend saves it in the database.
4. The backend recalculates the MMR for each muscle group the workout trained.
5. Both apps show the new MMR the next time they ask the backend.

## Not decided yet
- Backend language and framework, database, and what each app is built with.
- How users sign in.
- Whether apps can log workouts offline and sync later.
- The scoring rules for step 4 ([ADR 0002](/decisions/0002-mmr-per-muscle-group.md)).

## How to apply
When one of these is decided, record it in `decisions/`, update this note, and link each step above to the code that does it.
