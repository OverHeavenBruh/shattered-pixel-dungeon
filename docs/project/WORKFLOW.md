# Parallel development workflow

## Core rule

Use one Codex chat, one worktree, and one `codex/*` branch for one distinct outcome.
The local checkout is the integration foreground; worktrees are isolated background work.

Examples:

```text
codex/narrative-first-region
codex/mechanic-reputation
codex/mechanic-new-class
codex/docs-save-system
```

## Starting a task

1. Start from the latest accepted integration commit.
2. Select **Worktree** when creating the Codex chat.
3. Give the task one bounded outcome and name the allowed subsystem or files.
4. State acceptance checks before implementation begins.
5. Avoid assigning the same shared files to two active tasks.

Prompt template:

```text
Outcome:
Allowed scope:
Out of scope:
Acceptance checks:
Documentation to update:
Shared integration edit, if any:
```

## Integrating work

Only an integration task combines completed feature branches. It must:

1. inspect each branch and its verification report;
2. merge or cherry-pick one feature at a time;
3. resolve shared-file changes deliberately;
4. run the combined desktop build and relevant tests;
5. perform an isolated smoke test for user-visible behavior;
6. update design, architecture, and release notes;
7. leave a reproducible integration report.

## Narrative workflow

Narrative chats draft and review content under `docs/narrative/`. Approved text is moved into
runtime localization resources only by an integration task. This prevents a dialogue task and
a gameplay task from colliding in large shared `.properties` files.

## Documentation workflow

Documentation chats may describe existing verified behavior or record owner-approved design.
They must clearly label proposals and must not invent implementation status.

## Mechanic workflow

Each mechanic should first define its public boundary, state ownership, save impact, and tests.
If two mechanics require the same central registry, create or approve a shared extension point
before implementing both in parallel.
