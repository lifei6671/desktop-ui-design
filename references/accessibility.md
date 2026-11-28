# 无障碍规范

Web/WebView 以 WCAG 2.2 AA 适用条款为目标；原生结合平台辅助技术。以下为实现基线，非合规认证。

- 使用原生语义控件，图标按钮有可访问名称；表单有可见 label、错误关联（aria-describedby）、必要时 aria-invalid。自定义组件按 APG 完整实现角色、名称、状态及键盘模型。
- 普通文字对比度至少 4.5:1，大字至少 3:1；必要控件边界、图标和状态指示至少 3:1，适用标准例外时记录。浅色装饰边界不能是唯一识别线索。实际前景背景组合逐项测量。
- Web 指针目标优先 24×24 CSS px 或符合 WCAG 2.2 间距等例外，触屏建议 44px。所有主要操作可键盘完成。
- 2px 清晰焦点轮廓，焦点不被固定栏或浮层完全遮挡；不能用 outline:none 取消可见反馈。焦点与选择独立。
- 模态使用原生 dialog 或成熟组件，设置名称、合理初始焦点、背景不可交互，关闭恢复焦点；若触发元素消失则聚焦合理后继。
- 动态状态通过适当 live region 传达，不逐字符打断读屏；错误不只靠颜色，禁用用真实语义；不依靠悬停提供唯一入口。
- 拖拽提供非拖拽替代路径（适用时）；尊重 prefers-reduced-motion、系统缩放、强制颜色；检查 200% 缩放和窄窗。
- 验证键盘、实际屏幕阅读器（Windows Narrator/NVDA、macOS VoiceOver 按平台）、中文输入法。自动化扫描不能替代人工验证。

参考：https://www.w3.org/TR/WCAG22/ 、https://www.w3.org/WAI/ARIA/apg/ 、https://www.w3.org/WAI/ARIA/apg/practices/keyboard-interface/
