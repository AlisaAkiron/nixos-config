{ ... }:

{
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    onActivation = {
      autoUpdate = false;
      cleanup = "uninstall";
      upgrade = false;
      extraEnv = {
        HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS = "1";
      };
    };
    taps = [
      "skyhook-io/tap"
      "jetbrains/utils"
      "productdevbook/tap"
      "steipete/tap"
      "darrylmorley/whatcable"
      "espressif/eim"
      "abue-ammar/tinycast"
      "distroav/tap"
      "owo-network/brew"
    ];
    brews = [
      # Network
      "cloudflared"
      "syncthing"

      # Dev Tools
      "jenv"
      "opencode"
      "opentofu"
      "glab" # GitLab CLI
      "skyhook-io/tap/radar" # Kubernetes visibility tool
      "jetbrains/utils/qodana" # JetBrains Code Quality Platform
      "codeburn"
      "espressif/eim/eim" # Espressif IoT Development Framework (ESP-IDF) Manager
      "cmake" # Build system (required by many C/C++ projects and also EIM)
      "rustup" # Rust Toolchain Installer (for global rust environment)
      "owo-network/brew/tokens" # Token tracking

      # Libraries
      "sox" # Audio processing (required by Claude Code)

      # System Utils
      "mole"

      # Database System
      "duckdb"
      "mysql-client@8.4"
      "postgresql@19"
      "redis"
    ];
    casks = [
      # Tools
      "1password-cli"
      "gpg-suite"
      "maczip"
      "abue-ammar/tinycast/tinycast"
      "darrylmorley/whatcable/whatcable" # Cable Info
      "stats" # System monitoring tool
      "snapzy" # Screenshot and screen recording tool

      # MacOS Fix
      "mac-mouse-fix"
      "notunes"
      "openmtp"

      # Fonts
      "font-cascadia-code"
      "font-cascadia-mono"
      "font-caskaydia-cove-nerd-font"
      "font-fira-code"
      "font-intel-one-mono"
      "font-maple-mono-nf-cn"
      "font-geist-mono-nerd-font"
      "font-inter"
      "font-monocraft"
      "font-monocraft-nerd-font"
      "font-sarasa-gothic" # 更纱黑体

      # Apps
      "calibre"
      "coconutbattery"
      "telegram"
      "onlyoffice"

      # Multimedia
      "losslesscut"
      "moonlight"
      "parsec"
      "obs"
      "finetune"
      "handbrake-app"
      "ndi-tools"
      "distroav/tap/distroav"
      "libndi" # Dependency of distroav; declared so cleanup doesn't try to remove it

      # Creative
      "sigil"
      "kicad"
      "blender@lts"
      "figma"
      "adobe-dng-converter"

      # Dev Tools
      "antigravity"
      "antigravity-cli"
      "switchhosts"
      "xcodes-app"
      "orbstack"
      "devcleaner"
      "git-credential-manager"
      "claude"
      "productdevbook/tap/portkiller"
      "steipete/tap/codexbar"
      "bruno"
      "ghostty"
      "wireshark-app"

      # Quicklook Extensions
      "syntax-highlight" # Syntax Highlighting
      "qlmarkdown" # Markdown Preview
      "suspicious-package" # .pkg Installer Preview
      "quicklook-video" # Video Preview

      # Network
      "tailscale-app"
    ];
  };
}
