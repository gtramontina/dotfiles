{
  config,
  lib,
  pkgs,
  profile ? "personal",
  ...
}: {
  homebrew = {
    enable = true;

    onActivation = {
      upgrade = true;
      autoUpdate = true;
      cleanup = "zap";
      extraFlags = ["--force-cleanup"];
      # Activation runs under sudo, so the user-shell HOMEBREW_* vars don't apply.
      extraEnv = {
        HOMEBREW_NO_ENV_HINTS = "1";
        HOMEBREW_NO_ANALYTICS = "1";
      };
    };

    extraConfig = ''
      cask_args require_sha: true
      cask_args appdir: "${config.system.primaryUserHome}/Applications"
    '';

    taps = [
      {
        name = "stablyai/orca";
        trusted = true;
      }
    ];

    brews = [
      "mole"
    ];

    casks =
      [
        "1password"
        "8bitdo-ultimate-software-v2"
        "appcleaner"
        "betterdisplay"
        "brave-browser"
        "etcher"
        "little-snitch"
        "micro-snitch"
        "monodraw"
        "orbstack"
        "protonvpn"
        "shottr"
        "stablyai/orca/orca"
        "the-unarchiver"
        "tinycast"
        "zed@preview"
        "ghostty"
        "signal"
        "tailscale-app"
      ]
      ++ lib.optionals (profile == "work") [
        "antigravity-cli"
        "notion-calendar"
        "slack"
        "licecap"
        "pop-app"
      ];

    masApps = {};
  };
}
