#!/usr/bin/env bash
# install.sh: set up this machine after `chezmoi init --apply`. Profile `full`: packages, apps, your repos, tools,
# the sway session, services. Every step is safe to run again: it skips what's already there.
#
# Usage: ~/.local/share/chezmoi/install.sh [--list] [--dry-run] [STEP ...]
#   no STEP     run every step, in order
#   STEP ...    run only those steps (e.g. install.sh apt snaps)
#   --list      list the steps and what each does
#   --dry-run   say what each step would do; change nothing
#
# The profile (asked once at `chezmoi init`, kept in ~/.config/chezmoi/chezmoi.toml): `full` runs every step;
# `server` runs only the terminal toolkit (check, apt with install/apt-base.txt only, tools: nvim, uv, tmux's plugins),
# so a server has the same command line as the main machine (Q141, 2026-12-15); `configs` (dotfiles only) stops here. The package lists are in install/ beside this file.
# Docs: docs/install/ in the dotfiles repo. Log: ~/.local/state/logs/install.log.
set -uo pipefail

HERE=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
LISTS=$HERE/install
LOG=${XDG_STATE_HOME:-$HOME/.local/state}/logs/install.log
mkdir -p "$(dirname "$LOG")"
ENVF=$HOME/.config/shell-config/env
[ -f "$ENVF" ] && . "$ENVF"                   # PATH (scripts/bin) and the locations, as chezmoi put them
: "${GIT_CONTROLLED:=$HOME/git_controlled}"

STEPS=(check apt docker snaps flatpaks github repos tools session services secrets)
declare -A WHAT=(
  [check]="Ubuntu, not root, the profile (full, server; configs stops)"
  [apt]="apt packages: install/apt-base.txt, apt-desktop.txt, apt-dev.txt, apt-extras.txt"
  [docker]="Docker from Docker's own apt repository (the agent sandbox needs it); never the docker group"
  [snaps]="snap apps: install/snaps.txt"
  [flatpaks]="flatpak apps from flathub: install/flatpaks.txt"
  [github]="gh is logged in to GitHub (if not: says how, and stops)"
  [repos]="clone your repos (install/repos.txt) into \$GIT_CONTROLLED, and the links there (dotfiles, Working)"
  [tools]="nvim, uv, nvm and Node 20, tmux's plugin manager, yt-dlp, tree-sitter, Rust, zk, foot, the AppImages"
  [session]="the login-screen entry 'Sway (login shell)' (sudo)"
  [services]="Syncthing at boot; the job timers and linger (install-timers)"
  [secrets]="the secrets folder; lists which secret files to restore from KeePassXC (no values)"
)

PROFILE=$(chezmoi execute-template '{{ .profile }}' 2>/dev/null)
SERVER_STEPS=(check apt tools)      # what the server profile runs
DRY=0; ONLY=()
for a in "$@"; do
  case "$a" in
    -h|--help) sed -n '2,/^[^#]/{/^#/s/^# \{0,1\}//p}' "$0"; exit 0 ;;
    --list) for s in "${STEPS[@]}"; do printf '  %-9s %s\n' "$s" "${WHAT[$s]}"; done; exit 0 ;;
    --dry-run) DRY=1 ;;
    *) [ -n "${WHAT[$a]:-}" ] || { echo "install.sh: no step '$a' (install.sh --list)" >&2; exit 2; }; ONLY+=("$a") ;;
  esac
done

say()  { printf '%s\n' "$*" | tee -a "$LOG"; }
do_()  { if [ $DRY = 1 ]; then say "    would run: $*"; else say "    run: $*"; "$@" 2>&1 | tee -a "$LOG"; return "${PIPESTATUS[0]}"; fi; }
items() { grep -v '^\s*#' "$1" 2>/dev/null | sed 's/#.*//' | awk 'NF{print $1}'; }   # one item per line, comments dropped
FAILED=()

step_check() {
  [ "$(id -u)" != 0 ] || { say "  run install.sh as yourself, not root (it asks for sudo where needed)"; return 1; }
  grep -q '^ID=ubuntu' /etc/os-release || say "  ! not Ubuntu: the apt steps may not fit"
  local p; p=$(chezmoi execute-template '{{ .profile }}' 2>/dev/null)
  say "  profile: ${p:-unknown}"
  if [ "$p" = configs ]; then say "  the 'configs' profile installs nothing: done"; exit 0; fi
  [ "$p" = server ] && { say "  the 'server' profile: only ${SERVER_STEPS[*]} (the terminal toolkit)"; return 0; }
  [ "$p" = full ] || say "  ! no profile set (chezmoi init asks for it); going on as 'full'"
}

step_apt() {
  local want=() missing=() p
  local groups=(base desktop dev extras); [ "$PROFILE" = server ] && groups=(base)
  for g in "${groups[@]}"; do while read -r p; do want+=("$p"); done < <(items "$LISTS/apt-$g.txt"); done
  do_ sudo apt-get update -q || return 1
  for p in "${want[@]}"; do dpkg-query -W -f='${Status}' "$p" 2>/dev/null | grep -q 'install ok installed' || missing+=("$p"); done
  say "  ${#want[@]} listed, ${#missing[@]} not installed yet"
  [ ${#missing[@]} -gt 0 ] || return 0
  local ok=() gone=()
  for p in "${missing[@]}"; do apt-cache show "$p" >/dev/null 2>&1 && ok+=("$p") || gone+=("$p"); done
  [ ${#gone[@]} -eq 0 ] || say "  ! not in Ubuntu's lists (skipped): ${gone[*]}"
  [ ${#ok[@]} -eq 0 ] || do_ sudo apt-get install -y -q "${ok[@]}"
}

step_docker() {
  local pk=(docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin) p missing=()
  for p in "${pk[@]}"; do dpkg-query -W -f='${Status}' "$p" 2>/dev/null | grep -q 'install ok installed' || missing+=("$p"); done
  if [ ${#missing[@]} -eq 0 ]; then say "  docker: $(docker --version 2>/dev/null)"
  else
    if [ ! -f /etc/apt/sources.list.d/docker.list ]; then
      local arch code; arch=$(dpkg --print-architecture); code=$(. /etc/os-release && echo "$VERSION_CODENAME")
      do_ sudo install -m 0755 -d /etc/apt/keyrings || return 1
      do_ sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc || return 1
      do_ sudo chmod a+r /etc/apt/keyrings/docker.asc
      if [ $DRY = 1 ]; then say "    would write /etc/apt/sources.list.d/docker.list"
      else echo "deb [arch=$arch signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $code stable" | sudo tee /etc/apt/sources.list.d/docker.list >/dev/null; fi
    fi
    do_ sudo apt-get update -q && do_ sudo apt-get install -y -q "${missing[@]}" || return 1
  fi
  # the user database, not this login's groups (id -nG can fail, and a new member shows only after a new login)
  # never join the docker group: it is root without a password (2026-12-16, reply 1784); containers start with sudo
  if [[ " $(id -nG "$USER" 2>/dev/null) " == *" docker "* ]]; then
    say "  WARNING: you are in the docker group (root without a password): sudo gpasswd -d $USER docker, then log in again"
  else say "  docker group: not a member (as it should be)"; fi
}

step_snaps() {
  command -v snap >/dev/null || { say "  snap isn't installed"; return 1; }
  local s r=0
  say "  $(items "$LISTS/snaps.txt" | wc -l) listed"
  while read -r s; do
    snap list "$s" >/dev/null 2>&1 && continue
    do_ sudo snap install "$s" || do_ sudo snap install --classic "$s" || { say "  ! $s failed"; r=1; }
  done < <(items "$LISTS/snaps.txt")
  return $r
}

step_flatpaks() {
  command -v flatpak >/dev/null || { say "  flatpak isn't installed (the apt step installs it)"; return 1; }
  flatpak remotes --columns=name | grep -qx flathub || do_ sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || return 1
  local id ids=()
  while read -r id; do flatpak info "$id" >/dev/null 2>&1 || ids+=("$id"); done < <(items "$LISTS/flatpaks.txt")
  say "  $(items "$LISTS/flatpaks.txt" | wc -l) listed, ${#ids[@]} not installed yet"
  [ ${#ids[@]} -eq 0 ] || do_ sudo flatpak install -y --noninteractive flathub "${ids[@]}"
}

step_github() {
  command -v gh >/dev/null || { say "  gh isn't installed (the apt step installs it)"; return 1; }
  if gh auth status >/dev/null 2>&1; then say "  gh: logged in"; gh auth setup-git >/dev/null 2>&1; return 0; fi
  say "  gh is not logged in. Do this, then run install.sh again (it carries on where it stopped):"
  say "    gh auth login        (GitHub.com, HTTPS, paste a token: the fine-grained token in KeePassXC)"
  say "    gh auth setup-git"
  [ $DRY = 1 ] && return 0
  exit 3
}

step_repos() {
  mkdir -p "$GIT_CONTROLLED"
  local repo dest link r=0
  while read -r repo dest link; do
    dest=$(eval echo "$dest")
    if [ -e "$dest" ]; then say "  $repo: already at $dest"
    else mkdir -p "$(dirname "$dest")"; do_ gh repo clone "$repo" "$dest" || { say "  ! $repo failed"; r=1; continue; }; fi
    if [ "$link" != "-" ] && [ ! -e "$GIT_CONTROLLED/$link" ]; then do_ ln -s "$dest" "$GIT_CONTROLLED/$link"; fi
  done < <(grep -v '^\s*#' "$LISTS/repos.txt" | awk 'NF>=3')
  [ -e "$GIT_CONTROLLED/dotfiles" ] || do_ ln -s "$HOME/.local/share/chezmoi" "$GIT_CONTROLLED/dotfiles"
  return $r
}

step_tools() {
  hash -r
  if ! command -v nvim >/dev/null || [ "$(readlink -f "$(command -v nvim)")" = /snap/bin/nvim ]; then
    command -v install_nvim >/dev/null && do_ install_nvim || { say "  ! install_nvim not found (the repos step clones it)"; }
  else say "  nvim: $(nvim --version | head -1)"; fi
  if command -v uv >/dev/null; then say "  uv: $(uv --version)"; else do_ pipx install uv; fi
  if [ "$PROFILE" = server ]; then
    [ -d "$HOME/.tmux/plugins/tpm" ] && say "  tpm: present" || do_ git clone -q https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
    return 0     # the server profile stops here: no Node, Rust, AppImages or desktop tools
  fi
  if [ -d "$HOME/.nvm" ]; then say "  nvm: present"
  else do_ git clone -q https://github.com/nvm-sh/nvm.git "$HOME/.nvm" && do_ git -C "$HOME/.nvm" checkout -q v0.40.1; fi
  if [ $DRY = 0 ] && [ -s "$HOME/.nvm/nvm.sh" ]; then
    # shellcheck disable=SC1091
    . "$HOME/.nvm/nvm.sh"; nvm ls 20 >/dev/null 2>&1 && say "  node 20: present" || do_ nvm install 20
  fi
  [ -d "$HOME/.tmux/plugins/tpm" ] && say "  tpm: present" || do_ git clone -q https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
  # uv tools (one line each; `uv tool upgrade --all` updates them)
  for t in yt-dlp; do uv tool list 2>/dev/null | grep -q "^$t " && say "  $t: present" || do_ uv tool install "$t"; done
  # npm tools, in nvm's Node
  if [ $DRY = 0 ] && [ -s "$HOME/.nvm/nvm.sh" ]; then . "$HOME/.nvm/nvm.sh"
    command -v tree-sitter >/dev/null && say "  tree-sitter: present" || do_ npm install -g tree-sitter-cli; fi
  # Rust (rustup puts cargo in ~/.cargo/bin; shell-config/env adds it to PATH)
  [ -x "$HOME/.cargo/bin/cargo" ] && say "  rust: present" || do_ sh -c "curl -fsSL https://sh.rustup.rs | sh -s -- -y --no-modify-path"
  # built or downloaded by their own install scripts (REPO:scripts, install/)
  command -v zk >/dev/null && say "  zk: present" || { command -v install_zk >/dev/null && do_ install_zk; }
  [ -x "$HOME/.local/bin/foot" ] && say "  foot: $("$HOME/.local/bin/foot" --version | head -1)" || { command -v install_foot >/dev/null && do_ install_foot; }
  command -v install_appimages >/dev/null && do_ install_appimages || say "  ! install_appimages not found (the repos step clones it)"
}

step_session() {
  local f=/usr/share/wayland-sessions/sway-login.desktop
  local want=$'[Desktop Entry]\nName=Sway (login shell)\nExec=bash -lc sway\nType=Application'
  if [ "$(cat "$f" 2>/dev/null)" = "$want" ]; then say "  $f: in place"; return 0; fi
  if [ $DRY = 1 ]; then say "    would write $f (sudo)"; return 0; fi
  sudo mkdir -p "$(dirname "$f")" && printf '%s\n' "$want" | sudo tee "$f" >/dev/null && say "  wrote $f: pick 'Sway (login shell)' from the gear on the login screen"
}

step_services() {
  systemctl --user is-enabled syncthing.service >/dev/null 2>&1 && say "  syncthing: enabled" || do_ systemctl --user enable --now syncthing.service
  command -v install-timers >/dev/null && do_ install-timers || { say "  ! install-timers not found (the repos step clones it)"; return 1; }
}

step_secrets() {
  local d=${SECRETS_DIR:-$HOME/.config/secrets}
  [ -d "$d" ] || do_ install -d -m 700 "$d"
  local f missing=()
  for f in secrets_msmtp secrets_acq secrets_backup_spotify; do [ -s "$d/$f" ] || missing+=("$f"); done
  if [ ${#missing[@]} -eq 0 ]; then say "  every secret file is there"; return 0; fi
  say "  restore these from KeePassXC (docs/secrets/secrets_where.md says what each is): ${missing[*]}"
  say "    each: install -m 600 /dev/null $d/<name>, then paste the value in with nvim"
}

say ""; say "=== install.sh $(date '+%F %T') on $(hostname)$( [ $DRY = 1 ] && echo ' (dry run)')"
if [ ${#ONLY[@]} -gt 0 ]; then run=("${ONLY[@]}"); elif [ "$PROFILE" = server ]; then run=("${SERVER_STEPS[@]}"); else run=("${STEPS[@]}"); fi
for s in "${run[@]}"; do
  say "--- $s: ${WHAT[$s]}"
  "step_$s" || FAILED+=("$s")
done
say "=== done$( [ ${#FAILED[@]} -gt 0 ] && echo "; steps with problems: ${FAILED[*]} (fix, then run install.sh ${FAILED[*]})")"
[ ${#FAILED[@]} -eq 0 ]
