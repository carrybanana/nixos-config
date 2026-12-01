{ inputs, ... }:

{
  imports = [
    ./hyprland
    ./kitty
    # ./niri
    # ./umbriel
    inputs.catppuccin.homeModules.catppuccin
  ];

  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "mocha";
  };

  home = {
    username = "carry";
    homeDirectory = "/home/carry";
    stateVersion = "26.11";
  };
}
