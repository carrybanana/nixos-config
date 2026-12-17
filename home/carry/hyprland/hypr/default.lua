-- 这是 Hyprland 的 Lua 配置示例文件
-- 更多用法详见官方文档：https://wiki.hypr.land/Configuring/Start/
-- 注意：这里没有列出所有可用选项，完整列表请查看文档
-- 你可以（也应该）将配置拆分成多个文件
-- 单独创建文件后像这样引入：require("myColors")

------------------
---- 模块引入 ----
------------------
-- 外观与视觉（窗口圆角、阴影、模糊、动画曲线、布局配置、杂项设置）
require("appearance")

-- 开机自启动（如 fcitx5、Noctalia 状态栏、Polkit 认证代理等）
require("autostart")

-- 环境变量设置（如光标大小、主题等系统级环境变量）
require("env")

-- 输入设备（键盘布局、触摸板自然滚动、鼠标灵敏度、手势控制）
require("input")

-- 快捷键绑定（窗口管理、工作区切换、多媒体键、Noctalia 功能唤醒等）
require("keybinds")

-- 显示器配置（分辨率、刷新率、位置、缩放）
require("monitors")

-- 权限配置（控制应用对屏幕录制、插件加载等敏感操作的访问）
require("permissions")

-- 窗口与工作区规则（禁止窗口最大化、修复 XWayland 拖拽、特定窗口浮动等）
require("rules")

-- 全局概览
require("scrolloverview")
