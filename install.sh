#!/usr/bin/env bash
###############################################################################
# dotux — personal Arch Linux setup
#
# Reference machine: ASUS TUF Gaming F17 (FX707ZC) — Intel Alder Lake iGPU +
# NVIDIA RTX 3050 Mobile, btrfs root, systemd-boot, Hyprland desktop.
#
# Installs the packages this dotfiles setup actually uses (repo + AUR),
# enables the matching services, sets fish as login shell and links the
# dotfiles into place.
#
# Usage:
#   ./install.sh                 # everything (asks before AUR packages)
#   ./install.sh --yes           # everything, no questions
#   ./install.sh --aur           # AUR packages + ly only, then exit
#   ./install.sh --only cli      # just one package category (repeatable)
#   ./install.sh --list          # show categories and their packages
#   ./install.sh --dry-run       # print what would happen, change nothing
#
# Flags:
#   -y, --yes         assume "yes" for the AUR prompt
#       --no-aur      skip AUR packages in a full run
#       --only CAT    restrict to a package category (can repeat)
#       --list        list categories/packages and exit
#       --check-extensions  compare installed vicinae extensions with the
#                             manifest (install them from the store first)
#       --dry-run     do not run commands that change the system
#       --no-update   skip the initial `pacman -Syu`
#       --no-services skip service/system configuration
#       --no-link     skip linking dotfiles
#       --no-linutil  skip the final linutil (CTT Linux Utility) run
#       --no-reboot   do not offer to reboot at the end
#   -h, --help        this help
#
# Run as a normal user (sudo is used where needed). Do NOT run as root.
###############################################################################
set -euo pipefail

DOTUX_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="${XDG_STATE_HOME:-$HOME/.local/state}/dotux/install.log"

# ---------------------------------------------------------------------------
# options
# ---------------------------------------------------------------------------
ASSUME_YES=0
AUR_ONLY=0
SKIP_AUR=0
DO_UPDATE=1
DO_SERVICES=1
DO_LINK=1
DO_LINUTIL=1
PROMPT_REBOOT=1
LIST_ONLY=0
CHECK_EXTENSIONS=0
DRY_RUN=0
ONLY=()

usage() {
  awk 'NR > 1 && /^#/ { sub(/^# ?/, ""); print; next } NR > 1 { exit }' "${BASH_SOURCE[0]}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -y|--yes)     ASSUME_YES=1 ;;
    --aur)        AUR_ONLY=1 ;;
    --no-aur)     SKIP_AUR=1 ;;
    --only)       shift; ONLY+=("${1:-}") ;;
    --list)       LIST_ONLY=1 ;;
    --check-extensions) CHECK_EXTENSIONS=1 ;;
    --dry-run)    DRY_RUN=1 ;;
    --no-update)  DO_UPDATE=0 ;;
    --no-services) DO_SERVICES=0 ;;
    --no-link)    DO_LINK=0 ;;
    --no-linutil) DO_LINUTIL=0 ;;
    --no-reboot)  PROMPT_REBOOT=0 ;;
    -h|--help)    usage; exit 0 ;;
    *)            echo "unknown option: $1 (try --help)" >&2; exit 2 ;;
  esac
  shift
done

# ---------------------------------------------------------------------------
# output helpers
# ---------------------------------------------------------------------------
mkdir -p "$(dirname "$LOG_FILE")"
: > "$LOG_FILE"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*" | tee -a "$LOG_FILE"; }
ok()   { printf '\033[1;32mok\033[0m   %s\n' "$*" | tee -a "$LOG_FILE"; }
warn() { printf '\033[1;33mwarn\033[0m %s\n' "$*" | tee -a "$LOG_FILE"; }
err()  { printf '\033[1;31merr\033[0m  %s\n' "$*" | tee -a "$LOG_FILE" >&2; }

have()         { command -v "$1" >/dev/null 2>&1; }
is_installed() { pacman -Qq "$1" >/dev/null 2>&1; }

# run a command that changes the system (respects --dry-run)
run() {
  if (( DRY_RUN )); then
    printf '  [dry-run] %s\n' "$*" >&2
    return 0
  fi
  "$@"
}

# ask a yes/no question; never hangs when there is no tty
confirm() {
  local prompt="$1" default="${2:-n}" reply
  (( ASSUME_YES )) && return 0
  [[ -t 0 ]] || return 1
  read -r -p "$prompt " reply || reply=""
  reply="${reply:-$default}"
  [[ "$reply" =~ ^[Yy] ]]
}

FAILED=()

trap 'err "aborted at line $LINENO: $BASH_COMMAND"' ERR

# ---------------------------------------------------------------------------
# package lists
# ---------------------------------------------------------------------------
# ---- official repositories -------------------------------------------------
readonly PKG_BASE=(
  # build/base
  base-devel sudo git git-lfs github-cli openssh gnupg
  # kernel / boot / system maintenance
  linux-firmware intel-ucode sof-firmware
  btrfs-progs snapper zram-generator plymouth efibootmgr
  dkms linux-headers smartmontools power-profiles-daemon
  # networking
  networkmanager network-manager-applet nm-connection-editor
  iw wpa_supplicant
  # package / mirror maintenance
  pacman-contrib reflector
  # storage / devices
  ntfs-3g ntfsprogs android-file-transfer android-udev
  # everyday cli
  man-db man-pages nano vim less which wget curl jq
  unzip zip unrar 7zip
  # security / diagnostics
  nmap aircrack-ng ethtool usbutils pciutils
  # xdg
  xdg-user-dirs xdg-utils
)

readonly PKG_GPU=(
  # NVIDIA dGPU (RTX 3050 Mobile) + Intel iGPU
  nvidia-open-dkms nvidia-utils libva-nvidia-driver
  intel-media-driver libva-intel-driver libvpl vpl-gpu-rt vulkan-intel
  # compatibility drivers that were installed on the reference machine
  vulkan-nouveau vulkan-radeon
  xf86-video-amdgpu xf86-video-ati xf86-video-nouveau
)

readonly PKG_DESKTOP=(
  # Hyprland session
  hyprland hyprlock hyprpicker hyprpolkitagent
  awww waybar mako wl-clipboard grim slurp
  xdg-desktop-portal-hyprland xdg-desktop-portal-gtk
  # theming / portals
  qt5-wayland qt6-wayland qt5ct qt6ct kvantum nwg-look
  gnome-keyring polkit-gnome
  # mounts / notifications / media keys
  udiskie udisks2 brightnessctl libnotify playerctl
  # terminals
  kitty
)

readonly PKG_AUDIO=(
  pipewire pipewire-pulse pipewire-alsa pipewire-jack wireplumber
  gst-plugin-pipewire pavucontrol pamixer
)

readonly PKG_BLUETOOTH=(
  bluez bluez-utils bluetui
)

readonly PKG_MEDIA=(
  mpv vlc vlc-plugins-all yt-dlp obs-studio
)

readonly PKG_FONTS=(
  noto-fonts noto-fonts-cjk noto-fonts-emoji
  ttf-dejavu ttf-liberation ttf-libertinus
  ttf-cascadia-code-nerd ttf-firacode-nerd ttf-go-nerd
  ttf-jetbrains-mono-nerd otf-hasklig-nerd
)

readonly PKG_CLI=(
  fish starship fzf zoxide eza bat gum btop htop
  ripgrep fd yazi lazydocker lazygit
  fastfetch tokei
)

readonly PKG_DEV=(
  # languages / toolchains
  go nodejs npm bun deno zig rustup sccache
  # C/C++ and editors support
  clang llvm gdb cmake make ninja meson pkgconf
  shfmt shellcheck stylua tree-sitter tree-sitter-cli lua-language-server
  ols odinfmt
  # containers / databases / VMs
  docker docker-compose docker-buildx rootlesskit
  postgresql redis
  qemu-system-x86 edk2-ovmf virtiofsd
  # python
  python python-pip python-gobject python-psutil python-dbus
)

readonly PKG_EDITORS=(
  neovim zed
)

readonly PKG_APPS=(
  telegram-desktop peazip eog eog-plugins
)

readonly PKG_AI=(
  openai-codex
)

# ---- AUR -------------------------------------------------------------------
readonly PKG_AUR=(
  # desktop
  vicinae-bin hyprshade
  # fonts (persian-fonts pulls in every Persian font installed here)
  persian-fonts ttf-ioskeley-mono ttf-monocraft-nerd ttf-openmono-nerd
  # browsers / editors / AI tools
  google-chrome visual-studio-code-bin
  github-copilot-cli-bin
  # apps
  cliamp-bin misterdownloadmanager-bin flow-network-monitor-bin
  galaxybudsclient-bin v2rayn-bin
  fetch-git
  # dev
  docker-rootless-extras
)

# Installed on the reference machine but intentionally not managed here:
#   dunst                  mako is the active notification daemon
#   *-debug packages       debug symbols, huge and not needed
#   ghelper                manual /opt install (no AUR package)
#   odin                   built from ~/work/Odin
#   opencode               installed by the official installer into ~/.opencode
#   maia, sung, mimir, ..  personal projects built from ~/git and ~/work

# category order for a full run
readonly CATEGORY_ORDER=(
  base gpu desktop audio bluetooth media fonts cli dev editors apps ai aur
)

category_packages() {
  case "$1" in
    base)      printf '%s\n' "${PKG_BASE[@]}" ;;
    gpu)       printf '%s\n' "${PKG_GPU[@]}" ;;
    desktop)   printf '%s\n' "${PKG_DESKTOP[@]}" ;;
    audio)     printf '%s\n' "${PKG_AUDIO[@]}" ;;
    bluetooth) printf '%s\n' "${PKG_BLUETOOTH[@]}" ;;
    media)     printf '%s\n' "${PKG_MEDIA[@]}" ;;
    fonts)     printf '%s\n' "${PKG_FONTS[@]}" ;;
    cli)       printf '%s\n' "${PKG_CLI[@]}" ;;
    dev)       printf '%s\n' "${PKG_DEV[@]}" ;;
    editors)   printf '%s\n' "${PKG_EDITORS[@]}" ;;
    apps)      printf '%s\n' "${PKG_APPS[@]}" ;;
    ai)        printf '%s\n' "${PKG_AI[@]}" ;;
    aur)       printf '%s\n' "${PKG_AUR[@]}" ;;
    *)         return 1 ;;
  esac
}

list_packages() {
  local cat pkg
  for cat in "${CATEGORY_ORDER[@]}"; do
    printf '\n\033[1m%s\033[0m\n' "$cat"
    while IFS= read -r pkg; do
      printf '  %s\n' "$pkg"
    done < <(category_packages "$cat")
  done
}

# ---------------------------------------------------------------------------
# preflight
# ---------------------------------------------------------------------------
preflight() {
  if [[ "$EUID" -eq 0 ]]; then
    err "Do not run this script as root. Run as a normal user with sudo access."
    exit 1
  fi
  if ! have sudo; then
    err "sudo is required but not installed."
    exit 1
  fi
  if ! grep -qi 'arch' /etc/os-release 2>/dev/null; then
    err "This script targets Arch Linux only."
    exit 1
  fi
  for cat in "${ONLY[@]}"; do
    if ! category_packages "$cat" >/dev/null; then
      err "unknown category: $cat (see --list)"
      exit 2
    fi
  done
  info "dotux install starting — logging to $LOG_FILE"
  ok "preflight checks passed (Arch, non-root, sudo available)"
}

# ---------------------------------------------------------------------------
# yay (AUR helper)
# ---------------------------------------------------------------------------
bootstrap_yay() {
  if have yay; then
    ok "yay already present"
    return 0
  fi
  info "installing yay-bin (AUR helper)"
  if (( DRY_RUN )); then
    run sudo pacman -S --needed --noconfirm base-devel git
    run git clone --depth 1 https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
    run makepkg -si --needed --noconfirm
    return 0
  fi
  sudo pacman -S --needed --noconfirm base-devel git >> "$LOG_FILE" 2>&1
  local tmpdir
  tmpdir="$(mktemp -d)"
  git clone --depth 1 https://aur.archlinux.org/yay-bin.git "$tmpdir/yay-bin" >> "$LOG_FILE" 2>&1
  ( cd "$tmpdir/yay-bin" && makepkg -si --needed --noconfirm ) >> "$LOG_FILE" 2>&1
  rm -rf "$tmpdir"
  ok "yay installed"
}

# ---------------------------------------------------------------------------
# installers
# ---------------------------------------------------------------------------
install_repo_category() {
  local category="$1" pkg
  local -a pkgs=() missing=()
  mapfile -t pkgs < <(category_packages "$category")

  for pkg in "${pkgs[@]}"; do
    if is_installed "$pkg"; then
      ok "$pkg already installed"
    else
      missing+=("$pkg")
    fi
  done
  (( ${#missing[@]} )) || return 0

  info "installing $category (${#missing[@]} packages): ${missing[*]}"
  if (( DRY_RUN )); then
    run sudo pacman -S --needed --noconfirm "${missing[@]}"
    return 0
  fi
  if sudo pacman -S --needed --noconfirm "${missing[@]}" >> "$LOG_FILE" 2>&1; then
    ok "$category installed"
    return 0
  fi

  warn "batch install failed for $category — retrying one by one"
  for pkg in "${missing[@]}"; do
    if run sudo pacman -S --needed --noconfirm "$pkg" >> "$LOG_FILE" 2>&1; then
      ok "$pkg installed"
    else
      err "failed to install: $pkg"
      FAILED+=("$pkg")
    fi
  done
}

install_aur() {
  local pkg
  local -a missing=()

  for pkg in "${PKG_AUR[@]}"; do
    if is_installed "$pkg"; then
      ok "$pkg already installed"
    else
      missing+=("$pkg")
    fi
  done

  if (( ${#missing[@]} == 0 )); then
    ok "all AUR packages present"
    return 0
  fi

  if (( ! ASSUME_YES )); then
    echo
    warn "The following AUR packages are missing:"
    printf '  %s\n' "${missing[@]}"
    echo
    if ! confirm "Install them now? [Y/n]" y; then
      warn "skipping AUR packages (re-run with --aur)"
      return 0
    fi
  fi

  info "installing AUR packages (${#missing[@]}): ${missing[*]}"
  if (( DRY_RUN )); then
    run yay -S --needed --noconfirm --sudoloop "${missing[@]}"
    return 0
  fi
  if yay -S --needed --noconfirm --sudoloop "${missing[@]}" >> "$LOG_FILE" 2>&1; then
    ok "AUR packages installed"
    return 0
  fi

  warn "batch AUR install failed — retrying one by one"
  for pkg in "${missing[@]}"; do
    if run yay -S --needed --noconfirm --sudoloop "$pkg" >> "$LOG_FILE" 2>&1; then
      ok "$pkg installed"
    else
      err "failed to install: $pkg"
      FAILED+=("$pkg")
    fi
  done
}

# ---------------------------------------------------------------------------
# system / service configuration
# ---------------------------------------------------------------------------
enable_system_service() {
  local unit="$1"
  if ! systemctl cat "$unit" >/dev/null 2>&1; then
    warn "unit $unit not found — skipping"
    return 0
  fi
  if (( DRY_RUN )); then
    run sudo systemctl enable --now "$unit"
    return 0
  fi
  if sudo systemctl enable --now "$unit" >> "$LOG_FILE" 2>&1; then
    ok "enabled $unit"
  else
    warn "could not enable $unit"
  fi
}

enable_ly() {
  info "enabling ly display manager"
  if systemctl cat ly.service >/dev/null 2>&1; then
    enable_system_service ly.service
  elif systemctl cat 'ly@.service' >/dev/null 2>&1; then
    # Arch's ly ships as a template unit; tty2 is the usual choice
    if (( DRY_RUN )); then
      run sudo systemctl disable getty@tty2.service
    else
      sudo systemctl disable getty@tty2.service >> "$LOG_FILE" 2>&1 || true
    fi
    enable_system_service ly@tty2.service
    ok "ly will start on tty2 after reboot"
  else
    warn "ly is not installed — skipping display manager setup"
  fi
}

configure_zram() {
  if [[ -e /etc/systemd/zram-generator.conf ]]; then
    ok "zram is already configured"
    return 0
  fi
  info "writing zram-generator config (ram/2, zstd)"
  if (( DRY_RUN )); then
    printf '  [dry-run] write /etc/systemd/zram-generator.conf\n' >&2
    return 0
  fi
  sudo tee /etc/systemd/zram-generator.conf >/dev/null <<'EOF'
[zram0]
zram-size = ram * 2
compression-algorithm = zstd
swap-priority = 100
EOF
  sudo systemctl daemon-reload
  ok "zram configured"
}

setup_docker() {
  info "configuring docker"
  # rootless docker needs subordinate uid/gid ranges
  if ! grep -q "^$USER:" /etc/subuid 2>/dev/null; then
    if (( DRY_RUN )); then
      run sudo usermod --add-subuids 100000-165535 --add-subgids 100000-165535 "$USER"
    elif ! sudo usermod --add-subuids 100000-165535 --add-subgids 100000-165535 "$USER" \
        >> "$LOG_FILE" 2>&1; then
      warn "could not add subuid/subgid ranges"
    fi
  fi

  if is_installed docker-rootless-extras; then
    if (( DRY_RUN )); then
      run systemctl --user enable --now docker.socket
      return 0
    fi
    if systemctl --user enable --now docker.socket >> "$LOG_FILE" 2>&1; then
      ok "rootless docker enabled (user service)"
    else
      warn "could not enable rootless docker"
    fi
  else
    enable_system_service docker.socket
    if ! id -nG "$USER" | grep -qw docker; then
      run sudo usermod -aG docker "$USER" && ok "added $USER to the docker group"
    fi
  fi
}

setup_hyprshade() {
  info "setting up the hyprshade schedule"
  if ! have hyprshade; then
    warn "hyprshade not installed — skipping"
    return 0
  fi
  if (( DRY_RUN )); then
    run hyprshade install
    run systemctl --user daemon-reload
    run systemctl --user enable --now hyprshade.timer
    return 0
  fi
  if hyprshade install >> "$LOG_FILE" 2>&1; then
    systemctl --user daemon-reload >> "$LOG_FILE" 2>&1 || true
    if systemctl --user enable --now hyprshade.timer >> "$LOG_FILE" 2>&1; then
      ok "hyprshade timer enabled"
    else
      warn "could not enable hyprshade.timer"
    fi
  else
    warn "hyprshade install failed — check hypr/hyprshade.toml"
  fi
}

configure_reflector() {
  local conf=/etc/xdg/reflector/reflector.conf
  if ! grep -q '^--country' "$conf" 2>/dev/null; then
    info "configuring reflector (Iran mirrors, https, fastest first)"
    if (( DRY_RUN )); then
      printf '  [dry-run] write %s\n' "$conf" >&2
    else
      sudo mkdir -p "$(dirname "$conf")"
      sudo tee "$conf" >/dev/null <<'EOF'
--country Iran
--protocol https
--latest 20
--sort rate
--save /etc/pacman.d/mirrorlist
EOF
    fi
  else
    ok "reflector is already configured"
  fi
  enable_system_service reflector.timer
}

setup_services() {
  info "configuring system services"
  enable_system_service NetworkManager.service
  enable_system_service bluetooth.service
  enable_system_service power-profiles-daemon.service
  enable_system_service fstrim.timer
  enable_system_service paccache.timer

  # NVIDIA suspend/resume hooks (only exist with the nvidia packages)
  local unit
  for unit in nvidia-suspend.service nvidia-resume.service nvidia-hibernate.service; do
    [[ -n "$(systemctl list-unit-files "$unit" --no-legend 2>/dev/null)" ]] && \
      enable_system_service "$unit"
  done

  # ASUS GPU mode helper (installed outside pacman on the reference machine)
  if [[ -n "$(systemctl list-unit-files ghelper-gpu-boot.service --no-legend 2>/dev/null)" ]]; then
    enable_system_service ghelper-gpu-boot.service
  fi

  if [[ -f /etc/snapper/configs/root ]]; then
    enable_system_service snapper-timeline.timer
    enable_system_service snapper-cleanup.timer
  fi

  configure_zram
  configure_reflector
  enable_ly
  setup_docker
  setup_hyprshade
}

# ---------------------------------------------------------------------------
# shell / dotfiles
# ---------------------------------------------------------------------------
setup_shell() {
  info "setting fish as your login shell"
  local login_shell
  login_shell="$(getent passwd "$USER" | cut -d: -f7)"
  if [[ "$login_shell" != "/usr/bin/fish" ]]; then
    if (( DRY_RUN )); then
      run sudo chsh -s /usr/bin/fish "$USER"
    elif sudo chsh -s /usr/bin/fish "$USER" >> "$LOG_FILE" 2>&1; then
      ok "login shell changed to fish"
    else
      warn "could not change shell — run: chsh -s /usr/bin/fish"
    fi
  else
    ok "fish is already your login shell"
  fi

  have fish || { warn "fish not installed yet"; return 0; }

  if ! fish -c 'functions -q fisher' 2>/dev/null; then
    info "installing fisher (fish plugin manager)"
    if (( DRY_RUN )); then
      printf '  [dry-run] fish -c "curl ... | source && fisher install jorgebucaran/fisher"\n' >&2
    else
      fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher' \
        >> "$LOG_FILE" 2>&1 || warn "fisher install failed"
    fi
  elif (( ! DRY_RUN )); then
    fish -c 'fisher update' >> "$LOG_FILE" 2>&1 || warn "fisher update failed"
  fi
}

link_dotfiles() {
  info "linking dotfiles"
  if [[ ! -x "$DOTUX_DIR/link" ]]; then
    err "link script not found at $DOTUX_DIR/link"
    return 0
  fi
  if (( DRY_RUN )); then
    run "$DOTUX_DIR/link"
  elif "$DOTUX_DIR/link" >> "$LOG_FILE" 2>&1; then
    ok "dotfiles linked"
  else
    warn "link script reported errors (see $LOG_FILE)"
  fi
}

setup_rust() {
  info "setting up the complete Rust toolchain (rustup)"
  if ! have rustup; then
    warn "rustup not installed (the dev category provides it) — skipping Rust setup"
    return 0
  fi
  if (( DRY_RUN )); then
    run rustup toolchain install stable --profile complete
    run rustup default stable
    run rustup component add rust-analyzer rust-src rustfmt clippy
    return 0
  fi
  rustup toolchain install stable --profile complete >> "$LOG_FILE" 2>&1 \
    || warn "could not install the stable Rust toolchain"
  rustup default stable >> "$LOG_FILE" 2>&1 || true
  # profile complete already has these, but add them if the toolchain existed
  rustup component add rust-analyzer rust-src rustfmt clippy >> "$LOG_FILE" 2>&1 || true
  ok "Rust toolchain ready: $(rustup toolchain list | head -n1)"
}

check_vicinae_extensions() {
  local manifest="$DOTUX_DIR/vicinae/extensions.txt"
  local ext_dir="$HOME/.local/share/vicinae/extensions"
  [[ -f "$manifest" ]] || return 0
  local id
  local -a want=() missing=()
  mapfile -t want < <(grep -vE '^[[:space:]]*(#|$)' "$manifest")
  for id in "${want[@]}"; do
    [[ -d "$ext_dir/$id" ]] || missing+=("$id")
  done
  if (( ${#missing[@]} )); then
    warn "vicinae extensions missing (${#missing[@]}) — install them from the in-app store:"
    printf '  %s\n' "${missing[@]}" | tee -a "$LOG_FILE"
  else
    ok "all vicinae extensions present"
  fi
}

setup_xdg_dirs() {  info "creating XDG user directories"
  local dirs_file="$HOME/.config/user-dirs.dirs" var dir
  local -A seen=()
  if [[ ! -f "$dirs_file" ]]; then
    run xdg-user-dirs-update || true
    return 0
  fi
  # shellcheck disable=SC1090
  source "$dirs_file"
  for var in XDG_DESKTOP_DIR XDG_DOWNLOAD_DIR XDG_DOCUMENTS_DIR XDG_MUSIC_DIR \
             XDG_PICTURES_DIR XDG_VIDEOS_DIR XDG_PROJECTS_DIR XDG_TEMPLATES_DIR \
             XDG_PUBLICSHARE_DIR; do
    dir="${!var:-}"
    [[ -n "$dir" ]] || continue
    [[ -n "${seen[$dir]:-}" ]] && continue
    seen[$dir]=1
    run mkdir -p "$dir"
  done
  ok "XDG directories ready"
}

# ---------------------------------------------------------------------------
# summary
# ---------------------------------------------------------------------------
print_summary() {
  if (( ${#FAILED[@]} )); then
    echo
    warn "these packages failed and need a manual look:"
    printf '  %s\n' "${FAILED[@]}"
    warn "details: $LOG_FILE"
  fi

  cat << EOF

Next steps:
  1. Reboot (or log out and back in) so fish, docker and the display manager apply.
  2. ly will start Hyprland on boot.
  3. First nvim launch bootstraps LazyVim by itself.

Manual setup (not automated on purpose):
  GitHub + SSH
    gh auth login
    ssh-keygen -t ed25519 -C "\$USER@\$(hostname)"     # if you have no key yet
    gh ssh-key add ~/.ssh/id_ed25519.pub --title "\$(hostname)"
    ssh -T git@github.com
    # git identity is linked from git/.gitconfig

  Odin
    git clone https://github.com/odin-lang/Odin ~/work/Odin
    ( cd ~/work/Odin && ./build_odin.sh release )
    ln -sf ~/work/Odin/odin ~/.local/bin/odin

  Other things the script does not manage:
    - ghelper: /opt/ghelper was installed by hand (no AUR package).
    - opencode: use its official installer (~/.opencode).
    - bun global tools (cline, scriptc) if you want them: bun add -g ...
    - snapper: on a fresh btrfs install create the configs first
      (sudo snapper -c root create-config /), then re-run this script.

Notes:
  - AUR skipped? Re-run with: ./install.sh --aur
  - Full log: $LOG_FILE

EOF
}

run_linutil() {
  (( DO_LINUTIL )) || return 0
  info "starting linutil (CTT Linux Utility)"
  if (( DRY_RUN )); then
    printf '  [dry-run] curl -fsSL https://christitus.com/linux | bash\n' >&2
    return 0
  fi
  if [[ ! -t 0 || ! -t 1 ]]; then
    warn "linutil needs an interactive terminal — skipping"
    return 0
  fi
  if ! curl -fsSL https://christitus.com/linux | bash; then
    warn "linutil exited with an error"
  fi
  ok "linutil closed"
}

prompt_reboot() {
  (( PROMPT_REBOOT )) || return 0
  if [[ -t 0 ]]; then
    local reply
    read -r -p "Reboot now to apply all changes? [y/N] " reply || reply="n"
    if [[ "${reply:-n}" =~ ^[Yy] ]]; then
      info "rebooting..."
      sudo reboot
      return 0
    fi
  fi
  warn "reboot skipped — remember to reboot before relying on the new setup"
}

# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------
main() {
  if (( LIST_ONLY )); then
    list_packages
    exit 0
  fi

  if (( CHECK_EXTENSIONS )); then
    check_vicinae_extensions
    exit 0
  fi

  preflight

  if (( DO_UPDATE )); then
    info "updating system (pacman -Syu)"
    if (( DRY_RUN )); then
      run sudo pacman -Syu --noconfirm
    elif ! sudo pacman -Syu --noconfirm >> "$LOG_FILE" 2>&1; then
      warn "system update failed — continuing with the current package set"
    fi
  fi

  bootstrap_yay

  if (( AUR_ONLY )); then
    info "--aur mode: AUR packages only"
    install_aur
    (( DO_SERVICES )) && enable_ly
    ok "AUR pass complete"
    exit 0
  fi

  local -a categories=()
  if (( ${#ONLY[@]} )); then
    categories=("${ONLY[@]}")
  else
    categories=("${CATEGORY_ORDER[@]}")
  fi

  local cat
  for cat in "${categories[@]}"; do
    if [[ "$cat" == "aur" ]]; then
      (( SKIP_AUR )) && { warn "AUR packages skipped (--no-aur)"; continue; }
      install_aur
    else
      install_repo_category "$cat"
    fi
  done

  (( DO_LINK )) && link_dotfiles
  (( DO_SERVICES )) && setup_services
  setup_shell
  setup_rust

  if have fc-cache; then
    run fc-cache -f || true
  fi
  setup_xdg_dirs

  info "install complete"
  print_summary
  run_linutil
  prompt_reboot
  ok "done"
}

main "$@"
