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
| `APP:zathura` | the PDF viewer, **the default for PDFs** | opens a PDF where you left off; any program that opens a PDF (`xdg-open`, the file manager, Firefox's downloads) uses it |
| `APP:eog` (Eye of GNOME, "Image Viewer") | the image viewer, **the default for images** | a window app, not a terminal one; the viewer GNOME used; arrow keys for next and previous; prints with the normal print window (Ctrl+P) |
| `APP:pdfgrep` | search inside PDFs | used by `SCRIPT:pdf_search(sh)` |
| `PACKAGE:wl-clipboard` (`wl-copy`, `wl-paste`) | the clipboard from the terminal | `xclip` reaches only X11's clipboard, not sway's |
| `APP:zoxide` | jump to a much-used folder | `z <name>` |

## How to

**Copy a command's output to the clipboard:** `<command> | wl-copy`.

**Zoom in zathura:** `+` and `-`; `=` back to normal size; `s` fits the width, `a` the whole page; Ctrl+scroll.

**Print from zathura:** `:print`, then Enter: the print window opens (printer, pages, copies). It needs a printer set up; without one it offers only "Print to File".

**What opens what:** PDFs open with `APP:zathura` (`org.pwmt.zathura.desktop`); images (24 kinds: PNG, JPEG, GIF, WebP, ...) with `APP:eog` (`org.gnome.eog.desktop`; GNOME's own list names Loupe, which isn't installed, so GNOME used eog). Before 2026-12-25, PDFs opened with calibre's e-book viewer and images with ImageMagick's `display`. See one: `xdg-mime query default application/pdf` (or `image/png`); change one: `xdg-mime default <name>.desktop <type>` (names in `FOLDER:/usr/share/applications`).

## Where things are

- `FILE:~/.config/mimeapps.list`: which program opens which kind of file; `xdg-mime` writes it.
