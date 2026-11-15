---------------
---- 输入设备 ----
---------------
hl.config({
    input = {
        kb_layout  = "us",      -- 键盘布局
        kb_variant = "",        -- 键盘变体
        kb_model   = "",        -- 键盘型号
        kb_options = "",        -- 键盘选项
        kb_rules   = "",        -- 键盘规则
        follow_mouse = 1,       -- 焦点跟随鼠标
        sensitivity = 0,        -- 鼠标灵敏度：-1.0~1.0，0=不修改
        touchpad = {
            natural_scroll = false, -- 自然滚动
        },
    },
})

-- 三指水平滑动：切换工作区
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- 单设备配置示例
-- hl.device({
--     name        = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })
