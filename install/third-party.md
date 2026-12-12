# Third-party packages (not installed by install.sh)

These come from other companies' apt repositories or downloaded `.deb` files, so `install.sh` can't install them from Ubuntu. Install each by hand, from its own site, if wanted.

| Package | What | Where from |
|---|---|---|
| `docker-ce`, `docker-ce-cli`, `containerd.io`, `docker-buildx-plugin`, `docker-compose-plugin` | Docker (the AI sandbox needs it) | Docker's apt repository: docs.docker.com, "Install Docker Engine on Ubuntu" |
| `code` | Visual Studio Code | Microsoft's apt repository |
| `google-chrome-stable` | Chrome | google.com/chrome (.deb, adds Google's repo) |
| `microsoft-edge-stable` | Edge | Microsoft's apt repository |
| `draw.io` | draw.io desktop | github.com/jgraph/drawio-desktop releases (.deb) |
| `xppenlinux` | XP-Pen tablet driver (not wanted now) | xp-pen.com |
| `mkusb` | mkusb (boot drives) | the mkusb PPA (`ppa:mkusb/ppa`) |
| `evolution-decsync`, `libdecsync` | DecSync for Evolution | the DecSync PPA |
| `steam` | Steam | `sudo dpkg --add-architecture i386`, then `sudo apt install steam-installer` (multiverse) |
