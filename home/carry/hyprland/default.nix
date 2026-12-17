# {
#   ...
# }:
#
# {
#   home.file.hypr-config = {
#     source = ./hypr; # 本地目录 ./hypr/ 下放所有配置
#     target = ".config/hypr";
#     recursive = true;
#     # hyprland 重载钩子，文件变更自动刷新
#     onChange = "hyprctl reload";
#     # 本地手动改了文件切换报错时开启
#     force = true;
#   };
# }

{ inputs, pkgs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua"; # 关键

    plugins = [
      inputs.scrolloverview.packages.${system}.default
    ];

    extraLuaFiles = {
      # 入口文件
      defalut = {
        content = ./hypr/default.lua;
        autoLoad = false;
      };

      # 其余模块，autoLoad = false，由 hyprland.lua 内部的 require 引入
      appearance = {
        content = ./hypr/appearance.lua;
        autoLoad = false;
      };
      autostart = {
        content = ./hypr/autostart.lua;
        autoLoad = false;
      };
      env = {
        content = ./hypr/env.lua;
        autoLoad = false;
      };
      input = {
        content = ./hypr/input.lua;
        autoLoad = false;
      };
      keybinds = {
        content = ./hypr/keybinds.lua;
        autoLoad = false;
      };
      monitors = {
        content = ./hypr/monitors.lua;
        autoLoad = false;
      };
      permissions = {
        content = ./hypr/permissions.lua;
        autoLoad = false;
      };
      rules = {
        content = ./hypr/rules.lua;
        autoLoad = false;
      };
      scrolloverview = {
        content = ./hypr/scrolloverview.lua;
        autoLoad = false;
      };
    };

    extraConfig = ''
      require("init")
    '';
  };
}
