-------------------
---- 开机自启动 ----
-------------------
-- 文档：https://wiki.hypr.land/Configuring/Basics/Autostart/
-- 自启动必要进程（如通知服务、状态栏等）
-- 或开机直接运行你喜欢的应用
hl.on("hyprland.start", function ()
hl.exec_cmd("fcitx5 -d")  	-- 后台启动 fcitx5（-d = daemon）
hl.exec_cmd("noctalia -d")
hl.exec_cmd("systemctl --user start hyprpolkitagent") -- 启动 Polkit 认证代理
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
end)
