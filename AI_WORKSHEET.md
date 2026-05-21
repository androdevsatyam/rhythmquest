# RhythmQuest — AI Worksheet

Shared log for all teams using AI-assisted tools on this project.  
**One file, all tools** — append new entries at the bottom. Do not delete prior entries.

---

## How to use this file

| Column | What to record |
|--------|----------------|
| **Date** | When the session ran (YYYY-MM-DD) |
| **Team / Owner** | Squad or person (optional email/alias) |
| **Tool** | e.g. Cursor Agent, GitHub Copilot, ChatGPT, Claude, Codeium, etc. |
| **Model** | If known (e.g. Composer, GPT-4.1, Claude Sonnet) |
| **Input given** | Prompt, files @-mentioned, constraints, paths |
| **Tool reaction** | What the tool did: files created/changed, commands run, errors, refusals |
| **Outcome** | success / partial / failed / needs-review |
| **Artifacts** | Paths, PR links, commit SHAs, command outputs |
| **Follow-up** | What humans or the next session must do |

### Entry template (copy for each session)

```markdown
### [YYYY-MM-DD] — [Team] — [Tool] — [Outcome]

| Field | Value |
|-------|-------|
| **Tool** | |
| **Model** | |
| **User / prompt summary** | |
| **Input given (full intent)** | |
| **Files / context provided** | |
| **Commands run (if any)** | |
| **Tool reaction** | |
| **Files created / modified** | |
| **Errors or warnings** | |
| **Outcome** | success \| partial \| failed \| needs-review |
| **Artifacts** | |
| **Follow-up for humans** | |
```

---

## Project context (reference)

| Item | Value |
|------|-------|
| **Repo path** | `D:\WorkSpace\flutterproject\rhythmquest` |
| **Package** | `com.androdevsatyam.rhythmquest` |
| **Stack** | Flutter, Riverpod, GoRouter, GetIt, Clean Architecture |
| **Architecture doc** | `ARCHITECTURE.md` |
| **Generator scripts** | `tool/generate_architecture.ps1`, `tool/generate_features.ps1`, `tool/screens_config.json` |

---

## Log

<!-- Newest entries at the bottom. -->

### 2026-05-21 — Initial scaffold — Cursor Agent — success

| Field | Value |
|-------|-------|
| **Tool** | Cursor (Agent mode) |
| **Model** | Composer (agent router) |
| **User / prompt summary** | Create production-grade Flutter app architecture for **RhythmQuest** at `D:\WorkSpace\flutterproject`, package `com.androdevsatyam.rhythmquest`. Feature-first Clean Architecture with Riverpod, GoRouter, GetIt. No UI—only structure, routes, DI, placeholders, and screen documentation comments. |
| **Input given (full intent)** | Full folder tree under `lib/` (core, services, features×11, shared, di); every screen needs: empty widget, route, provider, model if needed; each screen file must include comments: Screen Purpose, Workflow (previous/next), Actions, Expected API calls, Analytics events. Example format provided for Login screen. |
| **Files / context provided** | Empty workspace; target parent folder `D:\WorkSpace\flutterproject` (other projects listed). User rules: git safety, no commits unless asked, minimize scope. |
| **Commands run (if any)** | `flutter --version` → Flutter 3.29.1 stable, Dart 3.7.0. `flutter create --org com.androdevsatyam --project-name rhythmquest rhythmquest` → 74 files. PowerShell: `generate_architecture.ps1` (core OK). `generate_features.ps1` → 39 screens, 11 features. `generate_infrastructure.ps1` → **failed** (PowerShell parse error: single quotes inside `@'...'@` here-strings broke on Dart string literals). Provider rename script → **partial break** (constructor names); rewritten manually via script. `flutter pub get`, `flutter analyze` → 0 errors, warnings only (unused `_repository` placeholders). |
| **Tool reaction** | Created new Flutter project; updated `pubspec.yaml` with dependencies; generated ~202 `lib/` files; wrote infrastructure by hand after script failure; generated `app_router.dart` with 39 GoRoutes; fixed provider naming (`splashProvider`, `SplashNotifier`); updated `test/widget_test.dart`; added `ARCHITECTURE.md`, `README.md`. |
| **Files created / modified** | New project: `rhythmquest/`. Key paths: `lib/main.dart`, `lib/app.dart`, `lib/core/**`, `lib/di/**`, `lib/services/**`, `lib/shared/**`, `lib/features/**` (all modules), `lib/core/router/app_router.dart`, `tool/*.ps1`, `tool/screens_config.json`, `ARCHITECTURE.md`, `README.md`, `pubspec.yaml`, `test/widget_test.dart`. |
| **Errors or warnings** | `generate_infrastructure.ps1`: missing `}` (Dart `'` inside PS here-strings). Provider regex pass: invalid constructor names (fixed). `flutter analyze`: unused imports removed; remaining warnings on unused `_repository` in use-case stubs. Python not on PATH (`gen_router.py` not executed—router written manually). |
| **Outcome** | **success** |
| **Artifacts** | App runs after `flutter pub get` + `flutter run`. Docs: `ARCHITECTURE.md`. |
| **Follow-up for humans** | Implement UI; wire `authRedirect` in `app_router.dart`; register feature DI in `injection.dart`; integrate real analytics/audio/IAP SDKs; teams append their own rows below. |

---

### [YYYY-MM-DD] — [Team name] — [Tool name] — [Outcome]

| Field | Value |
|-------|-------|
| **Tool** | |
| **Model** | |
| **User / prompt summary** | |
| **Input given (full intent)** | |
| **Files / context provided** | |
| **Commands run (if any)** | |
| **Tool reaction** | |
| **Files created / modified** | |
| **Errors or warnings** | |
| **Outcome** | |
| **Artifacts** | |
| **Follow-up for humans** | |

---

## Quick reference — common tools

| Tool | Typical "input given" | Typical "tool reaction" to log |
|------|------------------------|--------------------------------|
| **Cursor Agent** | Chat prompt + @files + rules | Edits, terminal commands, multi-file scaffold |
| **Cursor Tab / Copilot++** | Inline completion context | Single-file suggestion accepted/rejected |
| **GitHub Copilot Chat** | Selection + question | Explanation or patch suggestion |
| **ChatGPT / Claude (web)** | Paste error + code snippet | Text-only answer; note if not applied to repo |
| **Codeium / Windsurf / etc.** | Same as above | Same pattern |

---

## Rules for contributors

1. **Append only** — do not rewrite or delete other teams' entries.
2. **Be specific** — include paths, command names, and error messages when something fails.
3. **Record failures** — partial/failed entries help the next team avoid repeat mistakes.
4. **Link PRs/commits** when changes land in git.
5. **No secrets** — never paste API keys, tokens, or `.env` values.

---

*Last updated: 2026-05-21 — initial file + first log entry*
