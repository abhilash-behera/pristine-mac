# Pristine Mac

> **Understand before you delete.**

Pristine Mac is an interactive, safety-first CLI that audits your macOS storage, explains what is consuming disk space, and guides you through reclaiming storage one step at a time.

Unlike traditional cleanup utilities that aggressively delete files, **Pristine Mac always starts as a storage auditor**. It helps you understand **what**, **why**, and **how much** before asking if you want to remove anything.

---

# ⚠️ Important Disclaimer

**Pristine Mac permanently deletes files from your Mac.**

Although the project attempts to identify folders that are generally safe to remove (build caches, simulator runtimes, logs, temporary files, application caches, etc.), **it cannot determine what is important to you.**

**Always verify every item before confirming deletion.**

Before deleting anything, you should:

- Read the explanation provided by the tool.
- Verify that the folder does not contain anything important.
- Keep backups of important files.
- Skip any cleanup operation you are unsure about.
- Never delete something solely because it occupies a large amount of space.

Some applications automatically recreate deleted files. Others may require downloading data again or rebuilding caches. Certain cleanup operations may increase build times or reset application state.

The authors and contributors of this project are **not responsible for data loss, broken development environments, application issues, or any other consequences resulting from use of this software.**

**Use this software entirely at your own risk.**

---

# Why Pristine Mac?

Most cleanup applications have one thing in common:

> They tell you **what** to delete.

Pristine Mac first tells you:

- What the folder is.
- Why it exists.
- Which application created it.
- Whether it's generally safe to remove.
- What happens after deletion.
- How much storage can be recovered.

Only then does it ask:

> **Do you want to delete it?**

The philosophy is simple:

> **Understand before you delete.**

---

# Features

- 🔍 Read-only storage audit
- 🧹 Interactive cleanup
- 📊 Before & after storage reports
- 🧩 Modular plugin architecture
- 🔒 Safety-first design
- 🎯 Developer-focused cleanup
- 🖥 Native macOS terminal interface
- 🚫 Zero telemetry
- 🌐 No internet connection required

---

# Installation

Clone the repository.

```bash
git clone https://github.com/<your-github-username>/pristine-mac.git
cd pristine-mac
```

Run the installer.

```bash
./install.sh
```

The installer automatically:

- Verifies macOS.
- Checks required dependencies.
- Makes the executable runnable.
- Installs the `pristine` command globally.

After installation simply run:

```bash
pristine
```

No additional configuration is required.

---

# Operating Modes

## Audit Mode (Default)

```bash
pristine
```

or

```bash
pristine audit
```

Audit mode is completely **read-only**.

It scans your system and reports:

- Largest storage consumers
- Application caches
- Developer caches
- Docker storage
- Xcode storage
- Build artifacts
- Logs
- Temporary files
- Potential reclaimable storage

Nothing is modified.

Example:

```text
──────────────────────────────────────────────

Pristine Mac

Storage Audit

──────────────────────────────────────────────

Docker Build Cache ............ 11.2 GB

NVM Cache ..................... 9.1 GB

Spotlight Index ............... 5.8 GB

Notion Offline Cache .......... 3.2 GB

Apple Diagnostic Logs ......... 1.1 GB

──────────────────────────────────────────────

Potential Recovery

30.4 GB

Run

pristine clean

to begin interactive cleanup.

──────────────────────────────────────────────
```

---

## Interactive Cleanup

```bash
pristine clean
```

Pristine Mac walks through every cleanup candidate individually.

For every item it displays:

- Location
- Current size
- Description
- Why the folder exists
- Consequences of deleting it

Then asks for confirmation.

Example:

```text
──────────────────────────────────────────────

Docker Build Cache

Location

~/Library/Containers/com.docker.docker

Current Size

11.2 GB

Description

Docker stores intermediate build layers to speed up image builds.

Consequence

Future image builds may take longer until the cache is rebuilt.

Delete?

[y] Yes
[n] No
[i] More Information

──────────────────────────────────────────────
```

After cleanup:

```text
✓ Successfully removed Docker Build Cache

Space Reclaimed

11.2 GB

Current Free Space

74.6 GB
```

---

# Additional Modes

## Dry Run

```bash
pristine clean --dry-run
```

Runs the entire cleanup workflow without deleting anything.

Useful for testing.

---

## Batch Mode

```bash
pristine clean --yes
```

Automatically cleans all items classified as safe.

Every deletion is still logged.

---

## Run Selected Plugins

```bash
pristine clean --only docker,npm
```

Runs only the selected plugins.

---

## Skip Plugins

```bash
pristine clean --skip xcode,notion
```

Skips specified plugins.

---

## JSON Output

```bash
pristine audit --json
```

Produces machine-readable audit results.

Useful for automation.

---

## Verbose Mode

```bash
pristine audit --verbose
```

Displays every scanned location.

---

## Storage Report

```bash
pristine report
```

Displays:

- Current storage usage
- Previous cleanup history
- Total reclaimed storage
- Largest storage consumers
- Plugin statistics

---

# Supported Plugins

Current plugins include:

- Docker
- Xcode
- Simulator Runtimes
- npm
- Yarn
- NVM
- VS Code
- Chrome
- Firefox
- Notion
- WhatsApp
- Spotlight
- Apple Logs
- Downloads
- Mail

---

# Planned Plugins

Future plugins:

- Android Studio
- Gradle
- Flutter
- CocoaPods
- Homebrew
- Unity
- Unreal Engine
- Rust
- Go
- Maven
- pnpm
- Bun
- Ollama
- LM Studio
- JetBrains IDEs
- Cursor
- ChatGPT Desktop
- Claude Desktop
- Local AI Model Caches

---

# Project Structure

```text
pristine-mac
│
├── bin
│   └── pristine
│
├── lib
│
├── plugins
│
├── config
│
├── docs
│
├── tests
│
├── assets
│
├── install.sh
├── uninstall.sh
│
├── README.md
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── VERSION
└── .gitignore
```

---

# Plugin Architecture

Every cleanup module is a self-contained plugin.

Each plugin implements:

```zsh
scan()
describe()
clean()
verify()
```

The core CLI automatically discovers every plugin inside the `plugins/` directory.

Adding support for a new application should require dropping a single file into the plugins directory without modifying the core application.

---

# Safety Principles

Every plugin must:

- Never delete without confirmation.
- Verify the target exists.
- Calculate storage usage.
- Explain what the folder contains.
- Explain why it exists.
- Explain the consequences of deletion.
- Verify successful cleanup.
- Report reclaimed storage.

---

# Typical Workflow

```text
pristine

↓

Storage Audit

↓

Review Findings

↓

pristine clean

↓

Interactive Cleanup

↓

Cleanup Summary

↓

Final Storage Report
```

Pristine Mac is a **storage auditor first** and a **cleanup utility second**.

---

# Roadmap

## Version 0.1

- Core CLI
- Plugin framework
- Audit engine
- Docker plugin
- Xcode plugin
- npm plugin
- Yarn plugin
- NVM plugin
- Reporting

---

## Version 0.2

- Rich terminal UI
- Progress bars
- Colored output
- Automatic plugin discovery
- Configuration support

---

## Version 0.3

- Dry-run mode
- Batch mode
- JSON reports
- Ignore lists
- Export reports

---

## Version 1.0

- Homebrew installation
- Shell completion
- Interactive installer
- Automatic update checker
- Community plugin registry

---

# Contributing

Contributions are welcome.

The easiest way to contribute is by creating new plugins for applications that consume significant disk space.

Every contribution should follow the project's philosophy:

> **Explain first. Delete second.**

---

# License

MIT License