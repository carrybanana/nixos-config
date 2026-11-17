---------------------
---- 常用程序定义 ----
---------------------
-- 在这里设置你常用的软件
local terminal    = "kitty"      -- 终端
local fileManager = "dolphin"    -- 文件管理器
local menu        = "noctalia msg panel-toggle launcher"-- 应用启动器

---------------------
---- 快捷键绑定 ----
---------------------
local mainMod = "SUPER" -- 主修饰键：Win键

-- ======================
-- 布局切换 终极修复版（纯Lua原生，零报错）
-- ======================
-- 切换到 Dwindle 布局
hl.bind(mainMod .. " + ALT + D", function()
hl.config({ general = { layout = "dwindle" } })
end)

-- 切换到 Master 布局
hl.bind(mainMod .. " + ALT + M", function()
hl.config({ general = { layout = "master" } })
end)

-- 切换到 Scrolling 滚动布局
hl.bind(mainMod .. " + ALT + S", function()
-- 用完整配置写入方式，彻底规避 layoutmsg 找不到的问题
hl.config({ general = { layout = "scrolling" } })
end)

-- 基础快捷键
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal)) -- 打开终端
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close()) -- 关闭窗口
-- closeWindowBind:set_enabled(false) -- 禁用此快捷键

hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")) -- 退出会话
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager)) -- 文件管理器
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" })) -- 切换窗口浮动
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu)) -- 打开启动器
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- 伪平铺/伪浮动
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- 切换分割方向（仅dwindle）
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("noctalia msg panel-toggle session")) -- 打开 Noctalia 电源/会话菜单

-- 方向键切换焦点
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- 数字键切换工作区 / Shift+数字 移动窗口到工作区
for i = 1, 10 do
    local key = i % 10 -- 10对应0键
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
    end

    -- 专用工作区（scratchpad）
    hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic")) -- 呼出/隐藏专用工作区
    hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" })) -- 窗口移入专用工作区

    -- 鼠标滚轮切换工作区
    hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

    -- 拖拽/调整窗口：Win+鼠标左键拖拽、Win+鼠标右键调整大小
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    -- 窗口切换器 (类似 Alt+Tab，比如绑到 Super + Tab)
    hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher"))

    -- 锁屏 (比如绑到 Super + L)
    hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("noctalia msg lock-screen"))

    -- 笔记本多媒体键：音量、亮度
    hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
    hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
    hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
    hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

    -- 音乐控制（需安装 playerctl）
    hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
    hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
    hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
    hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
