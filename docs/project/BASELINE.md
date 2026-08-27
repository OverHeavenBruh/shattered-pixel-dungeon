# Verified upstream baseline

Verified on 2026-08-27 on Windows.

## Source

- Branch: `master`
- Commit: `7b8b845a76fe76c6b7c031ae9e570852411f56db`
- Upstream version: `3.3.8`
- Git status before and after build: clean

## Toolchain

- Git: `2.54.0.windows.1`
- Gradle Wrapper: `9.4.0`
- Build JVM: JetBrains OpenJDK `21.0.10`, bundled with Android Studio 2025.3
- Java bytecode target configured by the project: Java 11
- Android SDK: `C:\Users\Пользователь\AppData\Local\Android\Sdk`

## Desktop build

Command:

```powershell
powershell -ExecutionPolicy Bypass -File tools/windows/gradle.ps1 :desktop:release
```

Result: `BUILD SUCCESSFUL`.

Artifact:

- File: `desktop/build/libs/desktop-3.3.8.jar`
- Size: `53,761,488` bytes
- SHA-256: `B90D28D1B17700704920454549A4A6EDDCE5079B6140CB71A4DFCB3CC398A060`

## Test task status

The following upstream tasks complete successfully but contain no test source:

```text
:SPD-classes:test NO-SOURCE
:core:test NO-SOURCE
:desktop:test NO-SOURCE
```

This establishes compile health only. It is not evidence that game behavior is correct.
Behavioral changes require new focused tests and/or an isolated smoke test.

## Isolated desktop smoke

The release JAR was launched for 12 seconds with a temporary `user.home`. The process stayed
running, initialized the application controller, created only an isolated `settings.xml`, and
produced no stderr output. The normal Shattered Pixel Dungeon save directory was not modified.

The local smoke evidence is preserved outside Git under
`local-reports/baseline-smoke-20260827/`.

## Known upstream warnings

- Some source files use deprecated or unchecked Java APIs.
- Current scripts use Gradle features marked for removal before Gradle 10.

These warnings were present in the untouched upstream baseline and are not foundation regressions.
