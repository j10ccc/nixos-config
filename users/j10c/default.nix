{ pkgs, ... }:

{
  users.users.j10c = {
    name = "j10c";
    home = /Users/j10c;
    shell = pkgs.fish;
  };

  homebrew = {
    enable = true;
    brews = [ "mas" ];
    casks = [
      "antigravity"
      "google-gemini"
      "snipaste"
      "maccy"
      "ungoogled-chromium"
      "stats"
      "the-unarchiver"
      "telegram"
      "tencent-lemon"
      "docker-desktop"
      "obsidian"
      "clash-verge-rev"
      "apifox"
      "wechatwebdevtools"
      "adobe-creative-cloud"
      "moonlight"
      "ghostty"
      "balenaetcher"
      "ticktick"
      "feishu"
      "wechat"
      "vscodium"
    ];
    onActivation = {
      upgrade = true;
      cleanup = "zap";
    };
  };

  programs.fish.enable = true;

  system.primaryUser = "j10c";
}
