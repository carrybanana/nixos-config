-----------------------
---- 外观与视觉 ----
-----------------------
-- 文档：https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 5,     -- 窗口内部间距
        gaps_out = 20,    -- 窗口外部间距
        border_size = 2,  -- 边框大小
        col = {
            -- 激活窗口边框：渐变
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
          inactive_border = "rgba(595959aa)", -- 未激活窗口边框
        },
        -- 是否允许通过拖拽边框/间隙调整窗口大小
        resize_on_border = false,
        -- 开启前请阅读：https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/
        allow_tearing = false,
        layout = "scrolling", -- 默认布局：scrolling
    },
    decoration = {
        rounding       = 10,  -- 窗口圆角
        rounding_power = 2,   -- 圆角强度
        -- 窗口透明度
        active_opacity   = 0.9,  -- 当前聚焦窗口的不透明度（0.9 即 90% 不透明）
        inactive_opacity = 0.5,  -- 未聚焦窗口的不透明度（更透明一些）
        shadow = { -- 窗口阴影
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },
        blur = { -- 毛玻璃效果
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
            ignore_opacity = true, -- 模糊效果不再受窗口透明度影响
        },
    },
    animations = {
        enabled = true, -- 开启动画
    },
})
-- 让 Firefox 窗口忽略全局透明度，保持完全不透明,第一个 1.0 override 设定活动窗口的透明度为 1.0（完全不透明），并覆盖全局设置。第二个 1.0 override 设定非活动窗口的透明度也为 1.0，同样覆盖全局。
hl.window_rule({
    name = "firefox-full-opacity",
    match = { class = "^(firefox)$" },
    opacity = "1.0 override 0.9 override",
})

-- 动画曲线预设，文档：https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
-- 弹性动画
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

-- 全局动画参数
hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- 智能间距：仅一个窗口时无边距（取消注释启用）
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- Dwindle 布局设置
hl.config({
    dwindle = {
        preserve_split = true, -- 保留分割结构（建议开启）
    },
})

-- Master 布局设置
hl.config({
    master = {
        new_status = "master", -- 新窗口默认成为主窗口
    },
})

-- Scrolling 布局设置
hl.config({
    scrolling = {
        fullscreen_on_one_column = true, -- 单列时全屏
    },
})

----------------
---- 杂项设置 ----
----------------
hl.config({
    misc = {
        force_default_wallpaper = -1,    -- -1=默认；0/1=关闭动漫吉祥物壁纸
            disable_hyprland_logo   = false, -- 是否关闭 Hyprland logo/动漫背景
    },
})
