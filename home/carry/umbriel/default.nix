{
  inputs,
  ...
}:

{
  imports = [
    inputs.umbriel.homeModules.default
  ];

  programs.umbriel = {
    enable = true;
    settings = {
      general.autostart = [ "noctalia" ];
    
      keybinds = {
        # --- Apps (应用) ---
        "Mod+Return" = "spawn kitty";

        # --- Noctalia (桌面环境/系统控制) ---
        "Mod" = "spawn noctalia msg panel-toggle launcher";
        "XF86AudioLowerVolume" = "spawn noctalia msg volume-down";
        "XF86AudioMute" = "spawn noctalia msg volume-mute";
        "XF86AudioNext" = "spawn noctalia msg media next";
        "XF86AudioPlay" = "spawn noctalia msg media toggle";
        "XF86AudioPrev" = "spawn noctalia msg media previous";
        "XF86AudioRaiseVolume" = "spawn noctalia msg volume-up";
        "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";
        "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";

        # --- Focus (焦点切换) ---
        "Mod+Alt+Left" = "column-focus-tab-previous";
        "Mod+Alt+Right" = "column-focus-tab-next";
        "Mod+Down" = "window-focus-down";
        "Mod+J" = "window-focus-down";
        "Mod+F1" = "window-focus-next";
        "Mod+H" = "window-focus-left";
        "Mod+Left" = "window-focus-left";
        "Mod+WheelUp" = "window-focus-up";
        "Mod+K" = "window-focus-up";
        "Mod+Up" = "window-focus-up";
        "Mod+L" = "window-focus-right";
        "Mod+Right" = "window-focus-right";
        "Mod+WheelDown" = "window-focus-switch-floating";
        "Mod+Shift+T" = "window-focus-switch-floating";

        # --- Move & Size (移动与大小) ---
        "Mod+Comma" = "window-consume-left";
        "Mod+Ctrl+Comma" = "window-consume-from-left";
        "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.1";
        "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.1";
        "Mod+Ctrl+Period" = "window-consume-from-right";
        "Mod+Equal" = "window-modify-primary-extent +0.1";
        "Mod+Minus" = "window-modify-primary-extent -0.1";
        "Mod+Period" = "window-consume-right";
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+Up" = "window-move-up";
        "Mod+Shift+Down" = "window-move-down";
        "Mod+Shift+Left" = "column-move-left";
        "Mod+Shift+Right" = "column-move-right";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";

        # --- Windows (窗口操作) ---
        "Mod+Ctrl+F" = "window-toggle-maximize";
        "Mod+F" = "window-toggle-fullscreen";
        "Mod+M" = "window-toggle-maximize-to-edges";
        "Mod+P" = "window-toggle-pinned";
        "Mod+Q" = "window-close";
        "Mod+T" = "window-toggle-floating";
        "Mod+W" = "column-toggle-tabbed";

        # --- Scratchpad (暂存区) ---
        "Mod+Ctrl+Space" = "window-restore-from-scratchpad";
        "Mod+Shift+Space" = "window-move-to-scratchpad";
        "Mod+Space" = "scratchpad-toggle";
        "Mod+Tab" = "scratchpad-focus-next";

        # --- Workspaces (工作区) ---
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+Shift+9" = "window-move-to-workspace 9";

        # --- Overview (概览) ---
        "Mod+O" = "overview-toggle";

        # --- System (系统) ---
        "Mod+Escape" = "session-quit";
        "Mod+Shift+Escape" = "shortcuts-inhibit-toggle";
      };
    };
  };
}
