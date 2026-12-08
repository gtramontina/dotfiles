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
    };

    extraConfig = ''
      cask_args require_sha: true
      cask_args appdir: "${config.system.primaryUserHome}/Applications"
    '';

    taps = [
      {
        name = "abue-ammar/tinycast";
        trusted = true;
      }
      {
        name = "stablyai/orca";
        trusted = true;
      }
    ];

    brews = [
      "gemini-cli"
      "mole"
      "herdr"
    ];

    casks =
      [
        "1password"
        "8bitdo-ultimate-software-v2"
        "abue-ammar/tinycast/tinycast"
        "appcleaner"
        "balenaetcher"
        "betterdisplay"
        "brave-browser"
        "gitbutler" # Includes the but CLI.
        "handy"
        "herdr-app"
        "little-snitch"
        "micro-snitch"
        "monodraw"
        "orbstack"
        "protonvpn"
        "shottr"
        "stablyai/orca/orca"
        "the-unarchiver"
        "zed@preview"
        "ghostty"
        "signal"
        "tailscale-app"
        "stremio"
      ]
      ++ lib.optionals (profile == "work") [
        "lm-studio"
        "notion-calendar"
        "slack"
        "licecap"
        "pop-app"
      ];

    masApps = {};
  };
}
