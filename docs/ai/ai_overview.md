---
description: How an AI works on `MACHINE:main` and `MACHINE:backup-server` without being able to touch them: every change goes through `SCRIPT:ai_run(sh)`, which shows it, checks it, asks you, records it and runs it.
applies-to: `MACHINE:main` (and `MACHINE:backup-server` through it)
---

# Working with an AI: the gate

Applies to: `MACHINE:main`, and `MACHINE:backup-server` through it. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

An AI (now Claude, in a container) helps with this setup. Google's `APP:agy` can run in the same container (`launch-gemini`, `DOC:install_agent-sandbox`([../install/install_agent-sandbox.md](../install/install_agent-sandbox.md))) and is bound the same way. The AI can't see or touch the machines. Its only way onto them is to write one step, a bash script, into a file; you run `SCRIPT:ai_run(sh)`, which shows the step, checks it, asks you, records it and runs it. Together these are the gate: aimed at keeping an AI from adding security risks or catastrophic mistakes, with a full record of every change it makes.

- **The parts:**
  - `SCRIPT:ai_run(sh)` (`KEY:Super+Shift+r`): freezes the step, refuses hidden characters, shows it, checks it by fixed rules, asks, logs, runs (`DOC:ai_run`([ai_run.md](ai_run.md))).
  - The history log: every step, your answer and its output, append-only, out of the AI's reach (`DOC:ai_history-log`([ai_history-log.md](ai_history-log.md))).
  - sudo by fingerprint, so a fake password prompt can't steal the password (`DOC:login_sudo-fingerprint`([../login/login_sudo-fingerprint.md](../login/login_sudo-fingerprint.md))).
  - The AI's container: no Docker group for you, so no step can start a container with the whole disk (`DOC:install_agent-sandbox`([../install/install_agent-sandbox.md](../install/install_agent-sandbox.md))).
  - Undo: every repo snapshotted every 5 minutes, `APP:timeshift`, `APP:deja-dup` (`DOC:backups_overview`([../backups/backups_overview.md](../backups/backups_overview.md))).
- **Names:** the AI that writes the steps is `AI:orchestrator`; its container is `CONTAINER:orchestrator`. Nothing in the gate is tied to one AI: any AI or person that can write a file can use it.
- **Out of scope:** what the AI does inside its own container, and what you type yourself.

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:ai_run`([ai_run.md](ai_run.md)) | `SCRIPT:ai_run(sh)`, the only way an AI's step reaches `MACHINE:main`: what it shows and checks, what red and yellow mean, how to answer, normal and root steps, and the colours steps use. |
| `DOC:ai_history-log`([ai_history-log.md](ai_history-log.md)) | The record of every step `SCRIPT:ai_run(sh)` was given: its text, your answer and its output; append-only, and out of the AI's reach. |
<!-- pages:end -->

## Why it's set up this way

- **Nothing relies on the AI being right** (2026-12-15): the AI writes the steps, so it could be wrong or fooled (for example by instructions hidden in a web page it read). The safeguards are what you see, fixed checks that no AI can switch off, and a record the AI can't change.
- **A second AI reviewing each step was tried and removed** (2026-12-17 to 2026-12-18): it flagged most steps as high risk, so its warnings stopped meaning anything, and it cost a touch and about 45 seconds a step. Everything about it is archived in `REPO:scripts`, `FOLDER:ai/archived/ai_audit`, and on `MACHINE:main` in `FOLDER:/var/lib/ai_run/archive/20261218_auditor` (root only), with how to bring it back.
