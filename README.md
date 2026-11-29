# 🧩 DSH Plugins

> 我自己在用的 DeepSeek Harness（DSH）插件合集。
>
> 好用的直接收录（指向作者原仓库）；差点意思的我改过再用；找不到的就自己写。改过和自研的代码放在 [`plugins/`](plugins/)。
>
> 目前以界面交互为主（引用批注、编辑回溯、会话拖拽、输入增强、布局分屏、通知角标），以后会往里加功能类。

[![Catalog](https://img.shields.io/badge/catalog-v0.1.0-blue)](plugins.json)
[![Plugins](https://img.shields.io/badge/plugins-24%20curated-brightgreen)](plugins.json)
[![Profile](https://img.shields.io/badge/profile-desktop-orange)](#安装指南)
[![Baseline](https://img.shields.io/badge/DSH-0.2.2--rc.5-purple)](#)

本仓库只维护**索引、安装入口与更新命令**，不复制、不重新发布任何插件源码。每个条目都指向作者原仓库或官方 npm 构建包。

---

## 目录

现有 **24 条原样收录**（别人的插件，我只给索引），按六类划分：

- [✍️ 引用与批注](#️-引用与批注)
- [↩️ 编辑与回溯](#️-编辑与回溯)
- [🔀 会话流转](#-会话流转)
- [⌨️ 输入与发送](#️-输入与发送)
- [🪟 布局与分屏](#-布局与分屏)
- [🔔 通知与状态](#-通知与状态)

### ✍️ 引用与批注

| 插件 | 版本 | 用途 | 来源 |
|---|---:|---|---|
| `dsh-client-ui-quote` | 0.14.4 | 划词浮层「评论 / 添加到对话 / 侧边对话」，发出带编号注解块，发完可跳回原文改；右栏引用清单 | [BangBang-03/dsh-client-ui-quote](https://github.com/BangBang-03/dsh-client-ui-quote) |
| `@fanfan4589/dsh-annotation` | 2.6.1 | 评论框落在选区旁，一步成稿；支持聊天、文档、PDF、HTML 预览 | [feifandiv/dsh-annotation](https://github.com/feifandiv/dsh-annotation) |
| `dsh-quote-annotate-pro` | 0.5.5 | 编号引用块 + 跳回原文；额外支持 docx/PDF/Markdown/Excel 选区与语音输入 | [zhao-guang-ai/dsh-quote-annotate-pro](https://github.com/zhao-guang-ai/dsh-quote-annotate-pro) |
| `dsh-select-quote` | 0.4.12 | 划词批注 + 就地翻译 + 侧栏追问 + 用默认浏览器开链接 | [latte03/dsh-select-quote](https://github.com/latte03/dsh-select-quote) |
| `@rs-dsh/dsh-quote` | 0.3.4 | 极简：选中 → 写备注（可空）→ chip 攒在输入框上方，一次发；与自带「引用文本」并排共存 | [romany-saad/dsh-plugins](https://github.com/romany-saad/dsh-plugins) |
| `dsh-quote-reply` | 1.0.2 | Claude Code 式：选中后在弹窗里直接写回复，堆成块随消息一起发 | [gf691271/dsh-quote-reply](https://github.com/gf691271/dsh-quote-reply) |
| `dsh-annotation-rewind-scroll` | 0.3.0 | 批注 + ↑/↓ 翻历史提问并就地编辑重跑 | [liuming-dev/dsh-plugins](https://github.com/liuming-dev/dsh-plugins) |
| `dsh-annotation` | 0.1.11 | 划词打注释，输入框内以胶囊聚合，多条一起发 | [zengxiaolou/dsh-annotation](https://github.com/zengxiaolou/dsh-annotation) |

### ↩️ 编辑与回溯

| 插件 | 版本 | 用途 | 来源 |
|---|---:|---|---|
| `dsh-rewind-plugin` | 0.25.0 | 消息下方 `↶` 原地回退到任意更早的提问，可选一并还原工作区文件；`/rewind`、`/undo` | [SiriLee/dsh-rewind](https://github.com/SiriLee/dsh-rewind) |
| `dsh-plugin-message-edit` | 1.6.5 | 编辑用户消息并分叉，`‹n/m›` 版本计数、版本树与重试 | [SpookySandwich/dsh-plugin-message-edit](https://github.com/SpookySandwich/dsh-plugin-message-edit) |
| `dsh-message-rewind` | 1.4.1 | 编辑/回滚到任意轮，可连文件一起还原 | [xCube007/dsh-message-rewind](https://github.com/xCube007/dsh-message-rewind) |
| `dsh-edit-message` | 0.2.0 | 悬停自己的消息出铅笔，流式生成中也能打断重发 | [2648782102/dsh-edit-message](https://github.com/2648782102/dsh-edit-message) |
| `dsh-edit-rerun` | 1.0.0 | 输入框旁挑一条历史提问，只预填草稿不代发，原会话零改动 | [jinchenwu1220/dsh-edit-rerun](https://github.com/jinchenwu1220/dsh-edit-rerun) |

### 🔀 会话流转

| 插件 | 版本 | 用途 | 来源 |
|---|---:|---|---|
| `dsh-drag-graft` | 2.2.1 | 侧栏会话行/工作区行拖进对话区，变成输入框里的原生引用 chip | [yoyococo1234/dsh-drag-graft](https://github.com/yoyococo1234/dsh-drag-graft) |
| `dsh-sidenote` | 0.8.9 | 划选批注 + 右栏侧聊，结论可带回主线 | [g-yixuan/dsh-sidenote](https://github.com/g-yixuan/dsh-sidenote) |
| `dsh-ask-from-text` | 0.1.27 | 划词 → 浮窗追问 → 舞台/分支树 | [gbn0219/dsh-ask-from-text](https://github.com/gbn0219/dsh-ask-from-text) |
| `dsh-talk-map` | 0.8.26 | 白板式会话地图：卡片拖拽排布、连线 fork、空间记忆 | [Da0Mine/dsh-talk-map](https://github.com/Da0Mine/dsh-talk-map) |

### ⌨️ 输入与发送

| 插件 | 版本 | 用途 | 来源 |
|---|---:|---|---|
| `@wenaixi/dsh-prompt-history` | 2.8.3 | ↑ 历史、Ctrl+R、双 Esc 召回、划词引用、右键粘贴 | [Wenaixi/dsh-prompt-history](https://github.com/Wenaixi/dsh-prompt-history) |
| `dsh-composer-history` | 0.8.19 | 终端式输入历史 + Ctrl+R + 片段与模板 | [PerryLink/dsh-composer-history](https://github.com/PerryLink/dsh-composer-history) |
| `@qzsy/dsh-command-palette` | 1.6.0 | Command+K：会话 / 工作区 / 文件 / 动作，支持拼音搜索 | [codeup.aliyun.com/qzsy](https://codeup.aliyun.com/qzsy/dshmarket/deepseek-harness-market)（无 GitHub 镜像） |

### 🪟 布局与分屏

| 插件 | 版本 | 用途 | 来源 |
|---|---:|---|---|
| `dsh-multiview` | 0.1.101 | 2–4 个真会话分屏，键盘切换布局、布局可命名 | [Awenforever/dsh-multiview](https://github.com/Awenforever/dsh-multiview) |
| `@polunzh/dsh-pin` | 1.5.4 | 侧栏行拖拽排序 + 置顶 + 布局保存 | [polunzh/dsh-pin](https://github.com/polunzh/dsh-pin) |

### 🔔 通知与状态

| 插件 | 版本 | 用途 | 来源 |
|---|---:|---|---|
| `dsh-notify-me` | 1.28.3 | 完成 / 审批 / 提问弹系统通知（审批带「同意/拒绝」按钮），任务栏数字角标，点击回到对应会话 | [chromoany/dsh-notify-me](https://github.com/chromoany/dsh-notify-me) |
| `dsh-session-status-hub` | 0.6.0 | 会话状态中心：运行中 / 待回答 / 待查看 / 报错汇总，任务栏彩色点标记 | [railgun20001/dsh-session-status-hub](https://github.com/railgun20001/dsh-session-status-hub) |

---

## 🔧 我改过的 / 自己写的

代码在 [`plugins/`](plugins/)，可以直接被 DSH 当本地插件装。表里用 🔧 标改造、✍️ 标自研。

| 插件 | 基于谁 | 改了什么 | 状态 |
|---|---|---|---|
| _（待填）_ | — | — | 计划中 |

改造版要保留上游 LICENSE，写一份 `NOTICE.md` 说明上游地址和我改了什么，省得以后升级时找不到差异。

---

## 安装指南

> 默认目标 profile 为 `desktop`（桌面版）。开 Web 版时把 `--profile desktop` 换成 `--profile web`。

### 1. 单插件安装

```powershell
dsh plugin --profile desktop add dsh-client-ui-quote
```

`dsh` 不在 PATH 时（本机桌面版就是这种情况），用桌面版自带的 CLI：

```powershell
& "$env:LOCALAPPDATA\Programs\DeepSeek Harness\resources\runtime\cli\bin\dsh.cmd" plugin --profile desktop add dsh-client-ui-quote
```

或直接用图形界面：**设置 → 插件 → 添加插件**，输入包名。

### 2. 按目录装

> 本机执行策略若禁止运行脚本，用 `install.cmd`（自带 `-ExecutionPolicy Bypass`），或 `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -List`。

```powershell
# 列出全部条目
.\install.ps1 -List

# 装单条
.\install.ps1 -Plugin dsh-drag-graft

# 装某一类（按分类标题的英文 id：annotate / edit / flow / compose / layout / notify）
.\install.ps1 -Category annotate
```

macOS / Linux：

```bash
bash install.sh --list
bash install.sh --plugin dsh-drag-graft
```

### 3. 装完后

- **bundle 类插件建议彻底退出桌面版再重开**（托盘右键 → 退出），只刷新页面只更新客户端半边；
- 客户端插件刷新页面即可；
- 同类只装一个（见下方「避坑」）。

---

## 更新

多数插件没有独立 update 命令，**重跑同一条 `add` 即更新**：

```powershell
dsh plugin --profile desktop add dsh-rewind-plugin
```

少数有原生更新通道的：

| 插件 | 更新方式 |
|---|---|
| `dsh-notify-me` | 重跑 `add dsh-notify-me`；桌面版需重启应用 |
| `dsh-rewind-plugin` | 重跑 `add dsh-rewind-plugin` |
| `@qzsy/dsh-command-palette` | 从原仓库取新版重装（无 npm 公开源） |

---

## 避坑

**同类互斥**，同时装会抢同一个位置或重复触发：

| 位置 | 只能选一个 |
|---|---|
| 划词批注 | `dsh-client-ui-quote` / `@fanfan4589/dsh-annotation` / `dsh-quote-annotate-pro` / `dsh-select-quote` / `@rs-dsh/dsh-quote` |
| 消息编辑 | `dsh-plugin-message-edit` / `dsh-message-rewind` / `dsh-edit-message` / `dsh-edit-rerun`（`dsh-rewind-plugin` 可共存） |
| 通知角标 | `dsh-notify-me` / `dsh-session-status-hub`（会抢同一个任务栏位置） |
| 输入历史 | `@wenaixi/dsh-prompt-history` / `dsh-composer-history` |

**已知坏掉的**（装之前先看）：

- `@changfenhuang/dsh-annotation`：桌面版装了**窗口拖不动**（它铺了全屏 overlay 吃掉标题栏拖拽区，issue #81 未修）。
- `dsh-selection-quote`：拿裸 `> ` 当引用线格式，会落进宿主自带引用规则的先手位置，卖点的「💬 N 条注释」大概率渲染不出来。
- `@linxin666/dsh-client-ui-message-edit`：上游 2026-11-14 已退休、源码删除，别新装。

**改宿主 DOM 的**（`@polunzh/dsh-pin`、`dsh-multipane` 等）在 DSH 升级后最容易失效，升级后先看这几条。

**版本**：本目录条目按 DSH `0.2.2-rc.5` 核对。插件若声明 `engines.dsh`，DSH 会在安装/启动时按 `includePrerelease` 规则校验；没声明的能装但没有兼容保证。

---

## 维护

- 单一数据源：[`plugins.json`](plugins.json)，README 表格跟它对齐；
- 收录标准：我自己在用、能装上、近 30 天有更新；同类只留一个；
- 别人的插件只放索引和安装命令，代码不搬；我改过和自研的在 [`plugins/`](plugins/)。

## 免责

本仓库只提供检索与索引。插件运行在你本地的 DSH 进程里，安装前请自行审阅源码与依赖。不对第三方插件的安全性、稳定性作任何担保。
