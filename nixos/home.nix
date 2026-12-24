{ pkgs, inputs, ... }:

{
  # dotux — Home Manager configuration
  # Deploys all dotfiles from the dotux repo.

  home.stateVersion = "24.11";

  home.username = "rivethorn";
  home.homeDirectory = "/home/rivethorn";

  # ---------------------------------------------------------------------------
  # Home packages (user-level)
  # ---------------------------------------------------------------------------
  home.packages = with pkgs; [
    # User-level tools not needed system-wide
  ];

  # ---------------------------------------------------------------------------
  # Home session variables (env vars for the user session)
  # ---------------------------------------------------------------------------
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    GOPATH = "${home.homeDirectory}/go";
    RUSTC_WRAPPER = "sccache";
    HOMEBREW_NO_ENV_HINTS = "1";
    BUN_INSTALL = "${home.homeDirectory}/.bun";
    VCPKG_ROOT = "${home.homeDirectory}/vcpkg";
    HYDRA_PROMPT = "1";
  };

  home.sessionPath = with pkgs; [
    ${home.homeDirectory}/.local/bin
    ${home.homeDirectory}/.opencode/bin
    ${pkgs.go}/bin
    ${pkgs.bun}/bin
  ];

  # ---------------------------------------------------------------------------
  # Dotfiles — deployed as symlinks (like the link script)
  # ---------------------------------------------------------------------------
  home.file = {

    # ---- Fish shell ----
    ".config/fish/config.fish" = {
      source = ./dotfiles/fish/config.fish;
      type = "symlink";
    };
    ".config/fish/fish_plugins" = {
      source = ./dotfiles/fish/fish_plugins;
      type = "symlink";
    };
    ".config/fish/conf.d/fish_frozen_key_bindings.fish" = {
      source = ./dotfiles/fish/conf.d/fish_frozen_key_bindings.fish;
      type = "symlink";
    };
    ".config/fish/conf.d/fish_frozen_theme.fish" = {
      source = ./dotfiles/fish/conf.d/fish_frozen_theme.fish;
      type = "symlink";
    };
    ".config/fish/conf.d/mimir.fish" = {
      source = ./dotfiles/fish/conf.d/mimir.fish;
      type = "symlink";
    };
    ".config/fish/conf.d/pom.fish" = {
      source = ./dotfiles/fish/conf.d/pom.fish;
      type = "symlink";
    };
    ".config/fish/conf.d/rustup.fish" = {
      source = ./dotfiles/fish/conf.d/rustup.fish;
      type = "symlink";
    };
    ".config/fish/conf.d/theme-colors.fish" = {
      source = ./dotfiles/fish/conf.d/theme-colors.fish;
      type = "symlink";
    };
    ".config/fish/functions/fisher.fish" = {
      source = ./dotfiles/fish/functions/fisher.fish;
      type = "symlink";
    };
    ".config/fish/functions/fish_prompt.fish" = {
      source = ./dotfiles/fish/functions/fish_prompt.fish;
      type = "symlink";
    };
    ".config/fish/functions/fish_prompt.fish.bak" = {
      source = ./dotfiles/fish/functions/fish_prompt.fish.bak;
      type = "symlink";
    };
    ".config/fish/functions/try-rs.fish" = {
      source = ./dotfiles/fish/functions/try-rs.fish;
      type = "symlink";
    };
    ".config/fish/functions/try-rs-picker.fish" = {
      source = ./dotfiles/fish/functions/try-rs-picker.fish;
      type = "symlink";
    };

    # ---- Git ----
    ".gitconfig" = {
      source = ./dotfiles/git/.gitconfig;
      type = "symlink";
    };

    # ---- Hyprland ----
    ".config/hypr/hyprland.lua" = {
      source = ./dotfiles/hypr/hyprland.lua;
      type = "symlink";
    };
    ".config/hypr/hyprlock.conf" = {
      source = ./dotfiles/hypr/hyprlock.conf;
      type = "symlink";
    };
    ".config/hypr/hyprshade.toml" = {
      source = ./dotfiles/hypr/hyprshade.toml;
      type = "symlink";
    };
    ".config/hypr/.luarc.json" = {
      source = ./dotfiles/hypr/.luarc.json;
      type = "symlink";
    };
    ".config/hypr/sources/aesthetics.lua" = {
      source = ./dotfiles/hypr/sources/aesthetics.lua;
      type = "symlink";
    };
    ".config/hypr/sources/binds.lua" = {
      source = ./dotfiles/hypr/sources/binds.lua;
      type = "symlink";
    };
    ".config/hypr/sources/env.lua" = {
      source = ./dotfiles/hypr/sources/env.lua;
      type = "symlink";
    };
    ".config/hypr/sources/monitor.lua" = {
      source = ./dotfiles/hypr/sources/monitor.lua;
      type = "symlink";
    };
    ".config/hypr/sources/startup.lua" = {
      source = ./dotfiles/hypr/sources/startup.lua;
      type = "symlink";
    };
    ".config/hypr/sources/windowrules.lua" = {
      source = ./dotfiles/hypr/sources/windowrules.lua;
      type = "symlink";
    };

    # ---- Kitty ----
    ".config/kitty/98.conf" = {
      source = ./dotfiles/kitty/98.conf;
      type = "symlink";
    };
    ".config/kitty/atlas.conf" = {
      source = ./dotfiles/kitty/atlas.conf;
      type = "symlink";
    };
    ".config/kitty/bark.conf" = {
      source = ./dotfiles/kitty/bark.conf;
      type = "symlink";
    };
    ".config/kitty/cendre.conf" = {
      source = ./dotfiles/kitty/cendre.conf;
      type = "symlink";
    };
    ".config/kitty/colors.conf" = {
      source = ./dotfiles/kitty/colors.conf;
      type = "symlink";
    };
    ".config/kitty/compline.conf" = {
      source = ./dotfiles/kitty/compline.conf;
      type = "symlink";
    };
    ".config/kitty/current-theme.conf" = {
      source = ./dotfiles/kitty/current-theme.conf;
      type = "symlink";
    };
    ".config/kitty/gruber.conf" = {
      source = ./dotfiles/kitty/gruber.conf;
      type = "symlink";
    };
    ".config/kitty/gruvbox-mat-hard.conf" = {
      source = ./dotfiles/kitty/gruvbox-mat-hard.conf;
      type = "symlink";
    };
    ".config/kitty/guttenbergovitz.conf" = {
      source = ./dotfiles/kitty/guttenbergovitz.conf;
      type = "symlink";
    };
    ".config/kitty/jelly.conf" = {
      source = ./dotfiles/kitty/jelly.conf;
      type = "symlink";
    };
    ".config/kitty/kitty.app.png" = {
      source = ./dotfiles/kitty/kitty.app.png;
      type = "symlink";
    };
    ".config/kitty/kitty.conf" = {
      source = ./dotfiles/kitty/kitty.conf;
      type = "symlink";
    };
    ".config/kitty/kitty.conf.bak" = {
      source = ./dotfiles/kitty/kitty.conf.bak;
      type = "symlink";
    };
    ".config/kitty/neon-sunset.conf" = {
      source = ./dotfiles/kitty/neon-sunset.conf;
      type = "symlink";
    };
    ".config/kitty/noir.conf" = {
      source = ./dotfiles/kitty/noir.conf;
      type = "symlink";
    };
    ".config/kitty/turbo.conf" = {
      source = ./dotfiles/kitty/turbo.conf;
      type = "symlink";
    };
    ".config/kitty/unt.conf" = {
      source = ./dotfiles/kitty/unt.conf;
      type = "symlink";
    };
    ".config/kitty/themes/code-2026.conf" = {
      source = ./dotfiles/kitty/themes/code-2026.conf;
      type = "symlink";
    };
    ".config/kitty/themes/light-2026.conf" = {
      source = ./dotfiles/kitty/themes/light-2026.conf;
      type = "symlink";
    };

    # ---- Mako ----
    ".config/mako/config" = {
      source = ./dotfiles/mako/config;
      type = "symlink";
    };

    # ---- Neovim ----
    ".config/nvim/init.lua" = {
      source = ./dotfiles/nvim/init.lua;
      type = "symlink";
    };
    ".config/nvim/lazy-lock.json" = {
      source = ./dotfiles/nvim/lazy-lock.json;
      type = "symlink";
    };
    ".config/nvim/lazyvim.json" = {
      source = ./dotfiles/nvim/lazyvim.json;
      type = "symlink";
    };
    ".config/nvim/LICENSE" = {
      source = ./dotfiles/nvim/LICENSE;
      type = "symlink";
    };
    ".config/nvim/README.md" = {
      source = ./dotfiles/nvim/README.md;
      type = "symlink";
    };
    ".config/nvim/stylua.toml" = {
      source = ./dotfiles/nvim/stylua.toml;
      type = "symlink";
    };
    ".config/nvim/.gitignore" = {
      source = ./dotfiles/nvim/.gitignore;
      type = "symlink";
    };
    ".config/nvim/.neoconf.json" = {
      source = ./dotfiles/nvim/.neoconf.json;
      type = "symlink";
    };
    ".config/nvim/nvim-pack-lock.json" = {
      source = ./dotfiles/nvim/nvim-pack-lock.json;
      type = "symlink";
    };
    ".config/nvim/after/queries/odin/highlights.scm" = {
      source = ./dotfiles/nvim/after/queries/odin/highlights.scm;
      type = "symlink";
    };
    ".config/nvim/colors/bark.vim" = {
      source = ./dotfiles/nvim/colors/bark.vim;
      type = "symlink";
    };
    ".config/nvim/colors/caelus.lua" = {
      source = ./dotfiles/nvim/colors/caelus.lua;
      type = "symlink";
    };
    ".config/nvim/colors/darktooth-darker.lua" = {
      source = ./dotfiles/nvim/colors/darktooth-darker.lua;
      type = "symlink";
    };
    ".config/nvim/colors/neon-sunset.lua" = {
      source = ./dotfiles/nvim/colors/neon-sunset.lua;
      type = "symlink";
    };
    ".config/nvim/colors/visualstudio.lua" = {
      source = ./dotfiles/nvim/colors/visualstudio.lua;
      type = "symlink";
    };
    ".config/nvim/lua/config/autocmds.lua" = {
      source = ./dotfiles/nvim/lua/config/autocmds.lua;
      type = "symlink";
    };
    ".config/nvim/lua/config/keymaps.lua" = {
      source = ./dotfiles/nvim/lua/config/keymaps.lua;
      type = "symlink";
    };
    ".config/nvim/lua/config/lazy.lua" = {
      source = ./dotfiles/nvim/lua/config/lazy.lua;
      type = "symlink";
    };
    ".config/nvim/lua/config/options.lua" = {
      source = ./dotfiles/nvim/lua/config/options.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/bufferline.lua" = {
      source = ./dotfiles/nvim/lua/plugins/bufferline.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/clangd.lua" = {
      source = ./dotfiles/nvim/lua/plugins/clangd.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/csv.lua" = {
      source = ./dotfiles/nvim/lua/plugins/csv.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/disable-defaults.lua" = {
      source = ./dotfiles/nvim/lua/plugins/disable-defaults.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/hardtime.lua" = {
      source = ./dotfiles/nvim/lua/plugins/hardtime.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/indent-line.lua" = {
      source = ./dotfiles/nvim/lua/plugins/indent-line.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/krust.lua" = {
      source = ./dotfiles/nvim/lua/plugins/krust.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/lazygit.lua" = {
      source = ./dotfiles/nvim/lua/plugins/lazygit.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/leetcode.lua" = {
      source = ./dotfiles/nvim/lua/plugins/leetcode.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/main.lua" = {
      source = ./dotfiles/nvim/lua/plugins/main.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/odin.lua" = {
      source = ./dotfiles/nvim/lua/plugins/odin.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/tex.lua" = {
      source = ./dotfiles/nvim/lua/plugins/tex.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/theme.lua" = {
      source = ./dotfiles/nvim/lua/plugins/theme.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/typr.lua" = {
      source = ./dotfiles/nvim/lua/plugins/typr.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/vlang.lua" = {
      source = ./dotfiles/nvim/lua/plugins/vlang.lua;
      type = "symlink";
    };
    ".config/nvim/lua/plugins/zen.lua" = {
      source = ./dotfiles/nvim/lua/plugins/zen.lua;
      type = "symlink";
    };

    # ---- Scripts (to ~/.local/bin) ----
    ".local/bin/brightness" = {
      source = ./dotfiles/scripts/brightness;
      type = "symlink";
      mode = "755";
    };
    ".local/bin/get-touchpad-device" = {
      source = ./dotfiles/scripts/get-touchpad-device;
      type = "symlink";
      mode = "755";
    };
    ".local/bin/screenshot" = {
      source = ./dotfiles/scripts/screenshot;
      type = "symlink";
      mode = "755";
    };
    ".local/bin/toggle-aspect-ratio" = {
      source = ./dotfiles/scripts/toggle-aspect-ratio;
      type = "symlink";
      mode = "755";
    };
    ".local/bin/toggle-touchpad" = {
      source = ./dotfiles/scripts/toggle-touchpad;
      type = "symlink";
      mode = "755";
    };
    ".local/bin/toggle-transparency" = {
      source = ./dotfiles/scripts/toggle-transparency;
      type = "symlink";
      mode = "755";
    };
    ".local/bin/volume" = {
      source = ./dotfiles/scripts/volume;
      type = "symlink";
      mode = "755";
    };
    ".local/bin/waybar-runner.py" = {
      source = ./dotfiles/scripts/waybar-runner.py;
      type = "symlink";
      mode = "755";
    };

    # ---- Starship ----
    ".config/starship.toml" = {
      source = ./dotfiles/starship.toml;
      type = "symlink";
    };

    # ---- Vicinae ----
    ".local/share/vicinae/themes/bark.toml" = {
      source = ./dotfiles/vicinae/bark.toml;
      type = "symlink";
    };
    ".local/share/vicinae/themes/cendre.toml" = {
      source = ./dotfiles/vicinae/cendre.toml;
      type = "symlink";
    };
    ".local/share/vicinae/themes/gruber-darker.toml" = {
      source = ./dotfiles/vicinae/gruber-darker.toml;
      type = "symlink";
    };
    ".local/share/vicinae/themes/neon-sunset.toml" = {
      source = ./dotfiles/vicinae/neon-sunset.toml;
      type = "symlink";
    };
    ".local/share/vicinae/extensions.txt" = {
      source = ./dotfiles/vicinae/extensions.txt;
      type = "symlink";
    };

    # ---- Waybar ----
    ".config/waybar/config.jsonc" = {
      source = ./dotfiles/waybar/config.jsonc;
      type = "symlink";
    };
    ".config/waybar/style.css" = {
      source = ./dotfiles/waybar/style.css;
      type = "symlink";
    };
    ".config/waybar/mediaplayer.py" = {
      source = ./dotfiles/waybar/mediaplayer.py;
      type = "symlink";
    };

    # ---- XDG ----
    ".config/user-dirs.dirs" = {
      source = ./dotfiles/xdg/user-dirs.dirs;
      type = "symlink";
    };
    ".config/user-dirs.locale" = {
      source = ./dotfiles/xdg/user-dirs.locale;
      type = "symlink";
    };

    # ---- Zed ----
    ".config/zed/settings.json" = {
      source = ./dotfiles/zed/settings.json;
      type = "symlink";
    };
    ".config/zed/keymap.json" = {
      source = ./dotfiles/zed/keymap.json;
      type = "symlink";
    };
    ".config/zed/themes/bark.json" = {
      source = ./dotfiles/zed/themes/bark.json;
      type = "symlink";
    };
    ".config/zed/themes/cendre.json" = {
      source = ./dotfiles/zed/themes/cendre.json;
      type = "symlink";
    };

    # ---- Cliamp ----
    ".config/cliamp/config.toml" = {
      source = ./dotfiles/cliamp/config.toml;
      type = "symlink";
    };
    ".config/cliamp/radios.toml" = {
      source = ./dotfiles/cliamp/radios.toml;
      type = "symlink";
    };
  };
}