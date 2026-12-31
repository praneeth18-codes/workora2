# Repository Audit (`greatest`)

Date: 2026-12-31

## 1. Tooling Check

| Tool | Status | Actual Output / Notes |
|---|---|---|
| `flutter --version` | MISSING | `flutter` not recognized on PATH in current shell |
| `git --version` | PASS | `git version 2.56.1.windows.2` |
| `python --version` | MISSING | `python.exe` failed to run (`The file cannot be accessed by the system`) |
| `adb devices` | MISSING | `adb` not recognized on PATH in current shell |
| OpenCode | PASS (config present) | `opencode.json` present at repo root; `opencode --version` hit `EPERM: operation not permitted, mkdir 'C:\Users\Praneeth\.config\opencode'` in sandbox |

## 2. Agent Wiring Check

| File | Exists |
|---|---|
| `.agents/skills/commit-progression-changelog-builder/SKILL.md` | True |
| `setup/AGENTS.md` | True |
| `setup/COMMIT_COMMAND.md` | True |
| `opencode.json` | True |
| `setup/keylogger/Windows/logs/.gitkeep` | False |

## 3. Git Status

- **Branch**: `main` (tracking `origin/main` at `a95a8d8`)
- **Remote `origin`**: `https://github.com/praneeth18-codes/workora2.git` (fetch & push)
- **Staged files**: None
- **Untracked / Uncommitted changes**:
  - `setup/keylogger/Windows/logs/2026-12-31__10-26-32.log`
  - `AUDIT.md` (created by this audit)

## 4. Project Folders (`Source-Code/`, `apk/`, `assets/`, `setup/`)

Files found (excluding `.dart_tool/`, `build/`, `.idea/`, `*.iml`, `android/local.properties`):

- `Source-Code/`: Flutter project (`rainwater_calculator`, `lib/app.dart`, `lib/main.dart`, `lib/screens/{calculator,dashboard,guide,history}_screen.dart`, `lib/theme/app_theme.dart`, `test/widget_test.dart`, `android/`, `web/`, `pubspec.yaml`, `pubspec.lock`, `analysis_options.yaml`, `.gitignore`, `.metadata`, `README.md`)
- `apk/`: `README.md`
- `assets/`: `README.md`, `screenshots/01-app-shell.png`
- `setup/`: `AGENTS.md`, `COMMIT_COMMAND.md`, `README.md`, `setup.ps1`, `setup.sh`, `keylogger/README.md`, `keylogger/macos/key_tap_macos`, `keylogger/macos/logs/log.txt`, `keylogger/Windows/klog_logger.exe`, `keylogger/Windows/libgcc_s_seh-1.dll`, `keylogger/Windows/libstdc++-6.dll`, `keylogger/Windows/libwinpthread-1.dll`, `keylogger/Windows/logs/2026-12-31__10-26-32.log`, `keylogger/Windows/logs/log.txt`
