# desktop-ui-design

面向桌面生产力应用的现代复古纸感 UI Agent Skill。将暖灰白、苔藓绿、小圆角、轻量边框和紧凑信息布局，与成熟桌面交互、无障碍及工程验收规范结合。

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
| references/interaction-design.md | 状态、键盘、数据安全、平台交互 |
| references/component-patterns.md | 列表、编辑器、表单、菜单等场景 |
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

适用于 Tauri、Electron、原生桌面应用及桌面型 Web 应用；不绑定框架。默认浅色主题。视觉基于用户提供的桌面参考截图抽象，参数是工程基线；组件工作台为原创示意。

规范依据：[Agent Skills](https://agentskills.io/)、[Nielsen 可用性原则](https://www.nngroup.com/articles/ten-usability-heuristics/)、[Apple HIG](https://developer.apple.com/design/human-interface-guidelines/)、[Windows 应用设计](https://learn.microsoft.com/en-us/windows/apps/design/)、[WAI-ARIA APG](https://www.w3.org/WAI/ARIA/apg/)、[WCAG 2.2](https://www.w3.org/TR/WCAG22/)。

MIT License.
