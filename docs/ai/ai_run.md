---
description: `SCRIPT:ai_run(sh)`, the only way an AI's step reaches `MACHINE:main`: what it shows and checks, what red and yellow mean, how to answer, normal and root steps, and the colours steps use.
order: 1
applies-to: `MACHINE:main`
---

# ai_run

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

## How it works

The AI writes one step, a bash script, to `FILE:host/next.sh` in `FOLDER:$ARCH_DIR/LinuxSetupRejig` (the one folder both the AI's container and `MACHINE:main` see). You run `SCRIPT:ai_run(sh)`, or press `KEY:Super+Shift+r`, which opens a terminal running it. In order:

1. **Freezes the step:** copies `FILE:next.sh` into `FOLDER:~/.local/state/ai_run/work`, outside the AI's reach. From then on only that copy is shown, checked, fingerprinted, logged and run. If `FILE:next.sh` changes while you're looking, the change is kept aside as `next.sh.changed-<stamp>` and shown in red; the version you saw is the one used.
2. **Refuses hidden characters** (control codes, zero-width and direction marks): what you read must be what runs. A refused step is kept as `next.sh.refused-<stamp>` and logged.
3. **Shows the step**, syntax-highlighted, long lines wrapped.
4. **Checks it by fixed rules, with no AI involved**, listing each matching line with its number:
   - **Red: protected things:** Docker, `chattr`, users and groups, `su`, `pkexec`, `doas`, `base64`, `eval`, a download piped into a shell; the history log, `SCRIPT:ai_run(sh)` itself and `FOLDER:/usr/local/lib/ai_run`; sudoers, `FOLDER:/etc/pam.d`; SSH keys (`.ssh/`, `authorized_keys`), the secrets (`FOLDER:$SECRETS_DIR`, `.config/secrets`, `.env.secrets`), the GPG keys (`.gnupg`, `ENV:$GNUPGHOME`), `APP:gh`'s login (`.config/gh`, `ENV:$GH_CONFIG_DIR`) and `APP:agy`'s sign-in (`gemini-state`) (the last three since 2026-12-21); the shell's start-up files (`FILE:~/.bashrc`, `FILE:~/.profile`, `FOLDER:~/.config/shell-config`) and `FOLDER:/etc/agent-sandbox`; tools that could fake a password prompt (`read -s`, `stty -echo`, `/dev/tty`). A command counts where it runs, not where it's only mentioned (`echo docker` isn't red); a protected path counts anywhere.
   - **Red: destructive commands:** `rm -r`, `find -delete`, `dd`, `mkfs`, `shred`, `truncate`, `wipefs`, `fdisk`, `parted`, `git reset --hard`, `git push --force`, `chmod -R`, `chown -R`; ShellCheck's "could delete the wrong thing" warnings.
   - **Red: uses files in `FOLDER:Working`:** the AI could change such a file after you approve, so steps carry everything inside themselves.
   - **Red: a root step** (below).
   - **Yellow:** lines with `sudo` (in a normal step they will fail, see below); other ShellCheck warnings.
   - **Also shown in red, as a warning only** (it doesn't need `protected`): the history log isn't append-only (`DOC:ai_history-log`([ai_history-log.md](ai_history-log.md))).
5. **A banner** sums it up: white on red with the counts if anything is red; black on green "NOTHING RED" if not.
6. **Asks:**
   - `y` runs it; if anything is red you must type the word `protected` instead.
   - `n`: not now; the step stays waiting.
   - `d`: discard; kept as `next.sh.discarded-<stamp>` and logged, so a refused step can't quietly come back.
   - Ctrl+C at the question runs nothing; during a run it stops the step part way.
7. **Logs** the step, your answer and the seconds you took to the history log, before running.
8. **Runs it** from your home folder, in this terminal:
   - **A normal step** runs with "no new privileges": `sudo`, `su`, `pkexec` and any setuid program fail inside it, however they're written.
   - **A root step** has the line `# ai_run: root` in its first 5 lines. It is always red, and runs whole as root after one fingerprint touch at `SCRIPT:ai_run(sh)`'s own prompt, which names the step's fingerprint; root copies the frozen file into `FOLDER:/run`, checks the fingerprint again, and runs that copy. Its parts that should run as you use `runuser -l "$SUDO_USER" -c "..."`.
9. **Saves the output** to `FILE:host/run.log` (the latest run) and `next.sh.done-<stamp>.log`, beside a copy of what ran (`next.sh.done-<stamp>`), for the AI to read; and to the history log. The step file is renamed before it runs, so each step runs once.

**Root on `MACHINE:backup-server` (the t430)** runs inside a root step too: `FILE:/root/.ssh/t430-root` is readable only by root, so only a root step can use the key to log in as root on the t430 (`DOC:machines_backup-server`([../machines/machines_backup-server.md](../machines/machines_backup-server.md))). **No step asks you to type a password:** a step's output is logged, and a password typed into a remote prompt can show up in the output; a command that needs a password is given to you to run in your own terminal.

**What every step looks like** (rules the AI follows, in `LinuxSetupRejig/rules/rules_host-work.md`): a header naming the AI and its reply number, marked as the AI's description and not instructions; a comment above each part saying `ONLY READS`, `CHANGES ...`, `DELETES ...` or `SUDO`; everything it installs written out inside it; files for the AI in `ENV:$AI_RUN_OUT` (`FOLDER:host/out`, set by `SCRIPT:ai_run(sh)`); guarded deletes (an empty variable stops the step, paths printed first, things moved to `ENV:$ARCHIVE` where they fit); nothing that waits for typed input.

**The colours steps use** come from `FILE:/usr/local/lib/ai_run/say.sh`, the same scheme as `SCRIPT:ai_run(sh)`: `h` heading (cyan), `ok` done or fine (green ✔), `info` a plain fact (indented), `busy` working or waiting (blue …), `warn` worth your attention (yellow ▲), `bad` a problem or a stop (red ✖), `ask` what to type (magenta ➜). A step loads it with `. /usr/local/lib/ai_run/say.sh`. Any script can use it.

## How to

- **Run the waiting step:** `KEY:Super+Shift+r`, or `ai_run` in a terminal. Nothing waiting: it says so.
- **Read what a step did:** scroll up in its window, or `less` the history log (`DOC:ai_history-log`([ai_history-log.md](ai_history-log.md))).
- **Commands you paste by hand** (when `SCRIPT:ai_run(sh)` can't be used, e.g. on a text console): end them with `>| "$AI_OUT" 2>&1`; `ENV:$AI_OUT` is `FILE:host/out.txt`, where the AI reads the output.
- **Help:** `ai_run -h` prints the description at the top of the script.

## Where things are

| What | Where |
|---|---|
| The command | `FILE:/usr/local/bin/ai_run` (root-owned, so a step can't replace it without root and a red line) |
| Reference copy and README | `REPO:scripts`, `FOLDER:ai/ai_run` |
| The colour scheme | `FILE:/usr/local/lib/ai_run/say.sh` |
| The waiting step, its output, past steps | `FOLDER:$ARCH_DIR/LinuxSetupRejig/host`: `next.sh`, `run.log`, `next.sh.done-<stamp>` and `.log`, `next.sh.discarded-<stamp>` |
| Files a step leaves for the AI | `ENV:$AI_RUN_OUT` (`FOLDER:host/out`) |
| The history log | `FILE:~/.local/state/ai_run/history.log` |
| The key | `KEY:Super+Shift+r` in `FILE:~/.config/sway/config` |
| sudo asks every time | `FILE:/etc/sudoers.d/ai-run-every-time` (`DOC:login_sudo-fingerprint`([../login/login_sudo-fingerprint.md](../login/login_sudo-fingerprint.md))) |

## When something goes wrong

- **A password prompt appears in a terminal during a step, with no yellow sudo lines listed:** press Ctrl+C. sudo takes a fingerprint in terminal windows, so a terminal asking for the password is fake (`DOC:login_sudo-fingerprint`([../login/login_sudo-fingerprint.md](../login/login_sudo-fingerprint.md))).
- **The touch for a root step fails:** run it from a text console: Ctrl+Alt+F3, log in, `ai_run`, `protected`, then your password; `exit`, and Ctrl+Alt+F2 back to the desktop.
- **"sudo ... will FAIL (no new privileges)":** the step needs root but isn't marked as a root step. Answer `n` and tell the AI.
- **"next.sh changed after it was shown":** the AI rewrote the step while you were reading. The version you saw is the one used; tell the AI.
- **The window closes before you can read the end:** the output is in `FILE:host/run.log` and the history log.

## Why it's set up this way

- **Steps instead of pasting** (Nick, 2026-12-05: "I am getting bored of copy/pasting"); renamed from `claude_run` to fit any AI (2026-12-06).
- **A frozen copy** (2026-12-15, Nick: "how do I know what I am seeing ... is the command that will actually be run?"): checks on a file that can still change prove nothing.
- **Fixed checks, never an AI, decide what's red** (2026-12-15): they show even if an AI is wrong or fooled; the AI can add a warning, never clear one. The typed word `protected` makes a red step a decision, not a reflex.
- **No new privileges, and declared root steps** (2026-12-16, Nick: "how do I know the sudo prompts I am seeing are really sudo prompts?"): a step can't get root by a disguised sudo; root is asked for once, openly, for one exact file.
- **One colour scheme, short lines** (2026-12-17, Nick: "make EVERYTHING nice and colourful (and clear to read)"): dyslexia and ADHD; the important facts first and unmistakable.
