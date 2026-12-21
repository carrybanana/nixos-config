{
  inputs,
  ...
}:

{
  # 直接在这里导入 Noctalia 的 Home Manager 模块
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    # 建议开启，让 Noctalia 作为 systemd 用户服务自启动
    systemd.enable = true;

    settings = {
      idle = {
        # 评估顺序：先锁屏，再熄屏
        behavior_order = [
          "lock"
          "screen-off"
        ];

        behavior = {
          # 空闲 5 分钟锁屏
          lock = {
            action = "lock";
            enabled = true;
            timeout = 300.0;
          };

          # 空闲 10 分钟熄屏，有活动时 Noctalia 自动恢复显示
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 600.0;
          };
        };
      };
    };
  };
}
