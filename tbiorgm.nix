{ config, pkgs, inputs, ... }:
{
  imports = [
    ./firefox.nix
    ./fcitx5.nix
  ];

  home = {
    username = "tbiorgm";
    homeDirectory = "/home/tbiorgm";
    stateVersion = "26.05";
    shell.enableBashIntegration = true;
    packages = with pkgs; [
      fuzzel
      ghostty
    ];
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        qt6Packages.fcitx5-chinese-addons
        fcitx5-mozc
        fcitx5-gtk
      ];
    };
  };

  programs = {
    home-manager.enable = true;
    bash = {
      enable = true;
      enableCompletion = true;
      sessionVariables = {
        NIXOS_OZONE_WL = "1";
        MOZ_LEGACY_PROFILES = "1";
      };
    };
  };

  services = {
    gpg-agent = {
      enable = true;
      defaultCacheTtl = 1800;
      enableSshSupport = true;
    };
  };

  xdg = {
    enable = true;
    localBinInPath = true;
    userDirs = {
      enable            = true;
      createDirectories = true;
      desktop     = "${config.home.homeDirectory}/桌面";
      documents   = "${config.home.homeDirectory}/文档";
      download    = "${config.home.homeDirectory}/下载";
      music       = "${config.home.homeDirectory}/音乐";
      pictures    = "${config.home.homeDirectory}/图片";
      videos      = "${config.home.homeDirectory}/视频";
      templates   = "${config.home.homeDirectory}/模板";
      publicShare = "${config.home.homeDirectory}/公共";
      projects    = "${config.home.homeDirectory}/项目";
    };
  };
}
