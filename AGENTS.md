# Project instructions

## Project status

- This repository is a modified Shattered Pixel Dungeon project governed by GPLv3.
- `master` is the clean upstream baseline until the project owner explicitly changes the integration policy.
- Read `docs/project/README.md`, `docs/project/ARCHITECTURE.md`, and
  `docs/project/WORKFLOW.md` before making project changes.
- Treat checked-in documentation as the durable source of truth between chats.

## Parallel work and Git

- One outcome belongs to one Codex chat, one worktree, and one `codex/*` branch.
- Never implement two unrelated outcomes in the same branch.
- Never merge, rebase, force-push, publish, release, or modify `master` from a feature task.
- Only the integration task may combine feature branches and resolve cross-feature conflicts.
- Start from a clean status. Preserve user changes and unrelated work already present.
- Keep each change inside the files and subsystem named in the task. If another subsystem
  must change, document the dependency instead of expanding scope silently.
- Do not edit files currently owned by another active workstream.

## Shared integration files

Feature tasks must not change these without explicit integration ownership:

- root Gradle files and `settings.gradle`;
- application name, package name, version, icons, and signing configuration;
- save-format and migration code;
- global content, item, actor, scene, or localization registries;
- credits, license notices, updater/news endpoints, and release configuration.

When a feature requires one of these files, implement the isolated portion first and list
the exact integration edit in the handoff.

## Workstream boundaries

- Narrative drafting stays under `docs/narrative/` until an integration task moves approved
  text into runtime localization resources.
- Design and planning tasks stay under `docs/design/` or `docs/project/` unless code changes
  are explicitly requested.
- Mechanic tasks should use a bounded package or class group and add focused tests where the
  current architecture permits it.
- Documentation tasks must not opportunistically refactor production code.

## Build and verification

- On Windows, use `powershell -ExecutionPolicy Bypass -File tools/windows/gradle.ps1 <tasks>`
  so the project uses the JDK bundled with Android Studio when `JAVA_HOME` is unavailable.
- Minimum Java baseline is JDK 21 for running the current Gradle wrapper. The project emits
  Java 11-compatible bytecode.
- For code changes, run at least `:desktop:release` plus the most relevant checks.
- Current upstream test tasks contain no test sources. A `NO-SOURCE` result is not behavioral
  verification; add tests or perform an isolated smoke test when behavior changes.
- Do not launch the unmodified desktop game against the normal Windows profile. Until the
  app identity is changed, it can use the official Shattered Pixel Dungeon save directory.
- After verification, ensure generated files remain ignored and report the commands and results.

## Licensing and attribution

- Preserve `LICENSE.txt`, existing copyright headers, and existing in-game credits.
- Mark modified releases as modified and provide corresponding source under GPLv3.
- Do not present the project as an official Shattered Pixel Dungeon release.
- Do not add assets, code, fonts, music, or text without a known compatible license.
- Keep signing keys, tokens, passwords, and store credentials outside Git.

## Task handoff

Every completed task must report:

1. outcome and scope;
2. changed files;
3. verification performed and exact result;
4. known limitations or follow-up work;
5. shared-file integration edits still required;
6. branch name and commit hash, when a commit exists.
