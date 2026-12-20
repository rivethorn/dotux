{ config, inputs, pkgs, ... }:

{
  # dotux — NixOS system configuration
  # Reference machine: ASUS TUF Gaming F17 (FX707ZC)
  #   Intel Alder Lake iGPU + NVIDIA RTX 3050 Mobile, btrfs root, systemd-boot, Hyprland.

  imports = [
    ./hardware-configuration.nix
  ];

  nixpkgs.config = {
    allowUnfree = true;
  };

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi = {
        efiSysMountPoint = "/boot/efi";
      };
      efiVariables = {
        mountPoint = "/sys/firmware/efi/efivars";
      };
    };
    kernel = config.boot.kernelPackages.linux_latest;
    kernelModules = [ "btrfs" "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
    earlyModules = [ "btrfs" "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
  };

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaOpen;
    modesetting.enable = true;
    nvpmodel.enable = false;
    powerManagement.enable = true;
    powerManagement.finegrained = true;
    powerManagement.enableNvidiaSuspend = true;
    powerManagement.enableNvidiaHibernate = true;
    powerManagement.enableNvidiaResume = true;
    open = true;
    nvidiaSuspend.enable = true;
    nvidiaHibernate.enable = true;
    nvidiaResume.enable = true;
    prime.offload.enable = true;
    prime.offload.sink = true;
  };

  hardware.opengl = {
    enable = true;
    extraPackages = with pkgs; [
      libva-nvidia-driver
      intel-media-driver
      libva-intel-driver
      libvpl
      vpl-gpu-rt
      vulkan-intel
      vulkan-nouveau
      vulkan-radeon
    ];
  };

  hardware.cuda.enable = true;

  environment.sessionVariables = {
    XCURSOR_SIZE = "24";
    HYPRCURSOR_THEME = "Adwaita";
    HYPRCURSOR_SIZE = "24";
    GDK_BACKEND = "wayland,x11,*";
    QT_QPA_PLATFORM = "wayland;xcb";
    QT_STYLE_OVERRIDE = "kvantum";
    SDL_VIDEODRIVER = "wayland,x11";
    MOZ_ENABLE_WAYLAND = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    OZONE_PLATFORM = "wayland";
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_DESKTOP = "Hyprland";
    LIBVA_DRIVER_NAME = "nvidia";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    QT_QPA_PLATFORMTHEME = "qt6ct";
    QT_QPA_PLATFORMTHEME_QT6 = "qt6ct";
  };

  users.users.rivethorn = {
    isNormalUser = true;
    description = "Nick Qasemi";
    extraGroups = [ "networkmanager" "wheel" "docker" "video" "audio" ];
    shell = pkgs.fish;
    packages = with pkgs; [ ];
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [ "en_US.UTF-8/UTF-8" ];
  };
  time.timeZone = "Asia/Tehran";
  time.time = {
    enable = true;
    useNTP = true;
  };

  console = {
    keyMap = "us";
    font = "Lat2-Terminus16";
  };

  environment.systemPackages = with pkgs; [
    # base
    sudo git git-lfs github-cli openssh gnupg
    btrfs-progs snapper zram-generator efibootmgr
    dkms linux-headers smartmontools power-profiles-daemon
    # networking
    networkmanager network-manager-applet nm-connection-editor
    iw wpa_supplicant
    # storage / devices
    ntfs-3g android-file-transfer android-udev
    # everyday cli
    man-db man-pages nano vim less which wget curl jq
    unzip zip unrar p7zip
    # security / diagnostics
    nmap aircrack-ng ethtool usbutils pciutils
    # xdg
    xdg-user-dirs xdg-utils
    # gpu
    nvidia-utils libva-nvidia-driver
    intel-media-driver libva-intel-driver libvpl vpl-gpu-rt
    vulkan-intel vulkan-nouveau vulkan-radeon
    # desktop
    hyprland hyprlock hyprpicker hyprpolkitagent
    awww waybar mako wl-clipboard grim slurp
    xdg-desktop-portal-hyprland xdg-desktop-portal-gtk
    qt5-wayland qt6-wayland qt5ct qt6ct kvantum nwg-look
    gnome-keyring polkit-gnome
    udiskie udisks2 brightnessctl libnotify playerctl
    kitty
    # audio
    pipewire pipewire-pulse pipewire-alsa pipewire-jack wireplumber
    gst-plugin-pipewire pavucontrol pamixer
    # bluetooth
    bluez bluez-utils bluetui
    # media
    mpv vlc yt-dlp obs-studio
    # fonts
    noto-fonts noto-fonts-cjk noto-fonts-emoji
    ttf-dejavu ttf-liberation ttf-libertinus
    ttf-cascadia-code-nerd ttf-firacode-nerd ttf-go-nerd
    ttf-jetbrains-mono-nerd otf-hasklig-nerd
    # cli
    fish starship fzf zoxide eza bat gum btop htop
    ripgrep fd yazi lazydocker lazygit
    fastfetch tokei
    # dev
    go nodejs npm bun deno zig rustup sccache
    clang llvm gdb cmake make ninja meson pkgconf
    shfmt shellcheck stylua tree-sitter tree-sitter-cli lua-language-server
    docker docker-compose docker-buildx rootlesskit
    postgresql redis
    qemu-system-x86 edk2-ovmf virtiofsd
    python3 python-pip python-gobject python-psutil python-dbus
    # editors
    neovim zed
    # apps
    telegram-desktop peazip eog
    # ai
    openai-codex
  ];

  services = {
    NetworkManager.enable = true;
    bluetooth = {
      enable = true;
    };
    power-profiles-daemon.enable = true;
    fstrim.enable = true;
    snapper.enable = true;
    zramSwap.enable = true;
    zramSwap.zramDevices = [
      {
        size = "ram * 2";
        compressionAlgorithm = "zstd";
        swapPriority = 100;
      }
    ];
    displayManager.ly.enable = true;
    docker = {
      enable = true;
      rootless = true;
    };
    pipewire = {
      enable = true;
      alsa = { enable = true; };
      pulse = { enable = true; };
      jack = { enable = true; };
    };
    wireplumber.enable = true;
  };

  services.xserver.enable = false;
  services.xserver.videoDrivers = [ "nvidia" ];
  wayland.enable = true;

  systemd.logSettings = {
    journalSizeLimit = "100M";
  };

  nix.settings = {
    auto-optimise-store = true;
    auto-sandbox = true;
    max-jobs = "auto";
  };

  system.stateVersion = "24.11";
}
