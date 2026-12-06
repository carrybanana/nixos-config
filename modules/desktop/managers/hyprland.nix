{
  pkgs,
  inputs,
  ...
}:

{
  # hyprland
  nix.settings = {
    substituters = [
      "https://hyprland.cachix.org"
    ];
    trusted-public-keys = [
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
    ];
  };

  # 启用 Hyprland 系统级模块（核心：提供会话文件、依赖）
  programs.hyprland = {
    enable = true;
    withUWSM = false;
    xwayland.enable = true;

    # 启用 hyprland-plugins 插件
    # extraPackages = with pkgs; [
    #   hyprland-plugins
    # ];

    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  environment.systemPackages = with pkgs; [
    hyprpolkitagent
    kdePackages.dolphin
    kdePackages.kate
  ];
}
