---
description: The terminal (`APP:foot`) and the small programs used in `APP:foot` on `MACHINE:main`: fzf, ripgrep, bat, glow, zathura, the clipboard tools.
order: 2
applies-to: `MACHINE:main`
---

# The terminal and small programs

Applies to: `MACHINE:main`.

## How it works

| Program | What it's for | Notes |
|---|---|---|
| `APP:foot` | the terminal (`KEY:Super+Enter`) | built from source (`FOLDER:~/src/foot`), installed in `FOLDER:~/.local/bin` |
| `APP:fzf` | picking from a list by typing | Ctrl+T, Alt+C, Ctrl+R in the shell (`DOC:shell_terminal`([../shell/shell_terminal.md](../shell/shell_terminal.md))); used by `KEY:Super+c` and `KEY:Super+t` |
| `APP:ripgrep` (`rg`) | fast search in files | skips `.git` and ignored files; used in place of `fd` |
| `APP:bat` (`batcat`) | shows a file with colours | Ubuntu names it `batcat` |
| `APP:glow` | shows markdown in the terminal | the cheat sheets (`KEY:Super+/`) |
| `APP:zathura` | the PDF viewer | opens a PDF where you left off |
| `APP:pdfgrep` | search inside PDFs | used by `SCRIPT:pdf_search(sh)` |
| `PACKAGE:wl-clipboard` (`wl-copy`, `wl-paste`) | the clipboard from the terminal | `xclip` reaches only X11's clipboard, not sway's |
| `APP:zoxide` | jump to a much-used folder | `z <name>` |

## How to

**Copy a command's output to the clipboard:** `<command> | wl-copy`.
