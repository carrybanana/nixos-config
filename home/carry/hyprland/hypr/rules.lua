--------------------------------
---- 窗口与工作区规则 ----
--------------------------------
-- 文档：https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- 文档：https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- 全局禁止应用最大化（非常实用）
local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false) -- 关闭此规则

-- 修复 XWayland 应用拖拽问题
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- hyprland-run 窗口定位
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})
