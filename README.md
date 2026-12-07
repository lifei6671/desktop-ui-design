# desktop-ui-design

面向桌面生产力应用的 UI 与体验工程 Agent Skill。默认复古纸感，可选中性轻玻璃；统一组件、交互、动效、界面文案、无障碍及工程验收。

## 安装与使用

此仓库根目录本身就是一个符合 Agent Skills 格式的技能目录，目录名须为 desktop-ui-design。

- Codex：将整个目录复制到项目的 .agents/skills/desktop-ui-design，或用户级技能目录。
- Claude Code：将整个目录复制到项目的 .claude/skills/desktop-ui-design，或用户级 ~/.claude/skills/desktop-ui-design。
- 其他 Agent：按客户端的技能发现机制安装完整目录；不支持技能机制的客户端可直接读取 SKILL.md 并按资源索引加载。

不要只复制 SKILL.md，否则会丢失参考规范和资源。具体发现路径以客户端版本文档为准。

示例指令：“使用 desktop-ui-design 技能设计我的桌面下载器，保留现有业务，完成视觉和交互验收。”

## 目录

| 路径 | 内容 |
|---|---|
| SKILL.md | 技能元数据、触发条件、执行流程及完成条件 |
| references/visual-design.md | 色彩、排版、布局、组件视觉 |
| references/design-review.md | 六维设计审查、截图与代码证据、问题分级和修复验证 |
| references/interaction-design.md | 状态、键盘、数据安全、平台交互 |
| references/component-patterns.md | 列表、编辑器、表单、菜单等场景 |
| references/motion-design.md | 按使用频率分级的动效与微交互 |
| references/content-design.md | 文案、错误反馈与国际化 |
| references/neutral-glass.md | 可选中性轻玻璃视觉配置 |
| assets/neutral-glass-tokens.css | 轻玻璃主题覆盖层与材质降级 |
| references/accessibility.md | WCAG 2.2 AA 适用条款与键盘焦点 |
| references/acceptance-criteria.md | P0/P1 验收及测试证据 |
| assets/design-tokens.css | 全局语义设计令牌 |
| assets/components.css | 框架无关的示例组件样式 |
| assets/component-gallery.html | 可离线打开的交互式组件工作台 |
| scripts/validate.ps1 | 结构、引用、CSS 令牌及基础元数据检查 |

## 预览与校验

直接在浏览器打开 assets/component-gallery.html，无需构建、服务器、外部依赖。示例项目数据仅存当前页面内存，展示搜索、多选、新建表单、临时恢复和焦点管理，不作为生产业务实现。

在仓库根目录执行：

```powershell
powershell -NoProfile -File scripts/validate.ps1
```

校验脚本只检查静态结构与资源一致性，不替代实际浏览器、WebView、键盘及无障碍验收。

## 设计边界

适用于 Tauri、Electron、原生桌面应用及桌面型 Web 应用；不绑定框架。默认浅色纸感主题。已有应用沿用已选主题；若指定轻玻璃，先加载 design-tokens.css，再加载 neutral-glass-tokens.css，并在应用根节点设置 `data-ui-theme="neutral-glass"`；仅给实际覆盖内容的浮层添加 `ui-glass`。现有组件工作台仍展示纸感基线，目标项目负责组件适配及实机验证。纸感视觉基于用户提供的桌面参考截图抽象，参数是工程基线；组件工作台为原创示意。

规范依据：[Agent Skills](https://agentskills.io/)、[Nielsen 可用性原则](https://www.nngroup.com/articles/ten-usability-heuristics/)、[Apple HIG](https://developer.apple.com/design/human-interface-guidelines/)、[Windows 应用设计](https://learn.microsoft.com/en-us/windows/apps/design/)、[WAI-ARIA APG](https://www.w3.org/WAI/ARIA/apg/)、[WCAG 2.2](https://www.w3.org/TR/WCAG22/)。

补充参考：[Captae 架构与设计](https://github.com/sol1560/Captae/blob/main/docs/DESIGN.md)、[视觉](https://github.com/sol1560/Captae/blob/main/docs/design/README.md)、[动效](https://github.com/sol1560/Captae/blob/main/docs/MOTION.md)、[多语言](https://github.com/sol1560/Captae/blob/main/docs/I18N.md)。吸收通用设计原则，按本技能语义令牌与跨平台约束实现。

设计审查参考：[LLM UI Smells](https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb)。已融合到 [审查流程](references/design-review.md) 及视觉、文案、动效与验收规范；依据任务和证据取舍，保留现有主题与可访问性保障。

MIT License.
