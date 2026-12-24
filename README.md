# typst-writing

**简体中文** | [English](README.en.md)

> 基于 Typst 开发的 Skill：试图让 Typst 成为同时利好 AI 和人的文档格式。
> 愿景是（在某些情境下）让 `.typ` 能够成为 AI 时代的 `.docx`。

`.docx` 统治办公，靠的是“人点开就能改、发出去就能看”，但它对 AI 并不友好：二进制、二分布局参数、改一处版式要动一大片。Typst 把内容写成纯文本、把样式收进 `set`/`show`、编译只需毫秒到秒级——**AI 能直接读、直接改、直接编译验证，人也能直接读、直接改、直接看结果**。

`typst-writing` 要做的，是把“用 Typst 把文档写对、排好、验过”这件事，沉淀成 AI 助手可以直接加载的一套工作流。

# 简介

## 缘起：为什么会有这个技能

2026 年，在AI大爆发的当下，和 AI 合作写文档已经成为我们生活中的一部分，但我们会发现，很多时候不光要写、还要排。过去，纯人工写作的时候，这个“排”可能隐藏于无形中，但当面对AI时，才猛然惊觉其中的工作量，或许你也看到过agent在解析word文档版式的时候疯狂截图，而做不到直接点对点写入……这样朴素的需求在2026的当下难道没有一个现成的答案？我展开了探索（通过与AI对话）：

- **Word 不行。** `.docx` 是为“人点开就改”设计的，二进制打包、样式藏在散落的参数里，AI 读起来费劲、改起来更费劲，排出来的效果也常常走样。
- **HTML 也不行。** 每次让 AI 交网页，改一行字、挪一个段落都得再找它；我想自己动手微调某一处，却发现无从下手。
- **Markdown 差一口气。** 纯文字内容它完全够用，但我逐渐发现：除了基本的文字内容，我们往往还是需要一些排版，无论是按老师给的模版去排课程论文，抑或是编辑自己的个人简历，或许都需要一些更为复杂或者说花哨的东西——Markdown 的表达力和样式丰富度撑不住这些。

剩下的候选是 LaTeX 和 Typst。在 2026 年底这个时间点，我选了 Typst：源码是纯文本，AI 可以直接读、直接改、直接编译验证；样式写在源码里，我想微调哪一处自己改一行就行，不必每次都回头找 AI；语法比 LaTeX 温和得多，写法接近 Markdown，上手更快；中文断行、字体、公式、表格都有原生支持，编译是秒级的。

于是就有了这个技能：把我踩过的坑和验证过的做法固定下来，让 AI 按同一套流程写、同一套标准查，也让我自己随时能接管修改，同时利好 AI 和人，最终让人更轻松、更舒心。

## 这是什么

这不是一份 Typst 语法词典，而是一套**可执行的规范**：先语义后样式、中文先配置再写作、改一次编译一次、编译成功不等于排版正确（交付前必须渲染成 PNG 逐页看）。

本仓库遵循 `SKILL.md` 技能规范。安装后，当你在 opencode 等支持该规范的 AI 助手里提出 Typst 相关需求，助手会自动加载本技能，按里面的**任务路由表**读取对应参考文档，并用附带脚本完成编译与预检。

覆盖场景：课程论文、学术论文、技术报告、学位论文、杂志长文、幻灯片、简历、讲义、书籍章节；以及 Typst 语法速查、`set`/`show` 样式规则、中文排版（CJK 字体、首行缩进、标点、GB/T 7714 文献、标准文书版式）、公式、表格图、页面版式、模板开发、Universe 包选型、编译排错。

## 里面有什么

| 内容 | 位置 | 说明 |
|---|---|---|
| 主技能文件 | [`SKILL.md`](SKILL.md) | 五条原则、任务路由表、最小可用骨架、三模式速查、中文排版默认值、十四条硬规则、六步工作流、报错急救表、包选型、交付前检查清单 |
| 专题参考（13 份） | [`references/`](references/) | 从语言语法到版式设计与编译排错，按需查阅，不必通读 |
| 中文模板（13 套） | [`assets/templates/`](assets/templates/) | 均可直接编译，改内容即用；含学位论文、电子杂志长文、瑞士风幻灯片、学习笔记讲义、课程表、社媒图文卡，以及 3 套互补的简历骨架（共用七主题） |
| 辅助脚本（3 个） | [`scripts/`](scripts/) | 编译导出、中文排版预检、环境与字体体检 |

## 安装

把整个仓库放进 AI 助手的 skills 目录即可，技能随仓库更新：

```bash
# macOS / Linux：用户级安装（所有项目可用）
git clone https://github.com/MichaelZhouZ-studio/typst-writing.git ~/.config/opencode/skills/typst-writing
```

```powershell
# Windows PowerShell
git clone https://github.com/MichaelZhouZ-studio/typst-writing.git "$env:USERPROFILE\.config\opencode\skills\typst-writing"
```

- **只给某个项目用**：克隆到 `<项目>/.opencode/skills/typst-writing`。
- **不想用 git**：在仓库页点 `Code → Download ZIP`，解压后把文件夹改名为 `typst-writing` 放进上述目录，确保目录里直接能看到 `SKILL.md`。
- **更新**：进入该目录执行 `git pull`。
- 其他支持 `SKILL.md` 规范的助手，放入它们各自的 skills 目录即可（例如 Claude Code 的 `~/.claude/skills/`）。

# 快速开始

装上之后，直接用自然语言提需求：

- “用 Typst 写一份中文技术报告，要有封面、目录和 GB/T 7714 参考文献。”
- “把这份材料按国标规范版式排一下，页脚用 `— x —` 式页码。”
- “论文里的表格跨页了，表头要每页重复。”
- “这个 Typst 文件报 `unknown font family`，帮我看看怎么修。”
- “给这份文档做一遍编译前检查。”

助手会自己按 `SKILL.md` 的流程走：定规格 → 搭语义骨架 → 配全局样式 → 填内容 → 编译修错 → 逐页视觉验收 → 交付。

**第一次在某个设备上使用时**，助手会先问一次你愿意被怎么称呼，把回答写进技能目录下的 `preferences.local.json`（仅本机，已 gitignore、不随仓库提交）。之后**用本技能创建的每一份 `.typ`**——不管用模板还是从零写——都会写全 `#set document(title: ..., author: ..., description: ..., keywords: ...)`，导出的 PDF 属性栏里标题、作者、主题、关键字都有内容；创建程序由 Typst 自动填，制作工具在用 `scripts/typst_build.py` 编译时自动补（需本机有 PyMuPDF），直接 `typst compile` 会留空。个人文档的 `author` 用这个称呼，文档本身已有明确作者时（论文、简历、替别人排的稿、公文发文机关）则按文档内容填写。

## Typst 入门教程

有在线版和本地版供您选择，您可以看您个人的学习偏好。

在线版推荐您访问 [Typst中文社区导航](https://typst.dev/guide/) ，其中的 [快速开始](https://typst.dev/guide/quick-start.html) 和 [面向 Word 用户的快速入门向导](https://typst.dev/guide/word.html) 都是非常好的选择。

如果您习惯于从文件中学习，推荐您从本仓库中的 [Typst 入门教程](tutorial/typst-tutorial.typ) 开始：教程本身用 Typst 写成，源码即示例。四部分均已完整：快速上手（纸张、字体与字号、首行缩进、换行、各级标题）、基础文档、学术写作、Word → Typst 对照速查，可按需跳读。

> 中文字体与 `zh(n)` 字号映射的权威说明见 [03-中文排版](references/03-中文排版.md) §2.1、§2.7；教程中的字号表取自 §2.7。

### 手动使用脚本（可选）

脚本不依赖 AI 助手，也可以自己跑。需要 Python 3.9+，以及本机的 `typst` CLI（没有时自动回退到 `pip install typst` 的 Python 包）。

```bash
# 编译成 PDF（默认输出同名 .pdf）
python scripts/typst_build.py 文档.typ

# 逐页导出 PNG，用于视觉验收
python scripts/typst_build.py 文档.typ --png --ppi 150

# 只导出部分页 / 指定分辨率 / 监听改动自动重编译
python scripts/typst_build.py 文档.typ --png --pages 1-3 --ppi 144
python scripts/typst_build.py 文档.typ --watch

# 追加字体目录与包目录
python scripts/typst_build.py 文档.typ --font-path ./fonts --package-path ./packages
```

```bash
# 编译前中文排版预检：半角标点、手写编号、未定义引用、反斜杠路径、
# 漏写版本的 @preview 包、LaTeX/Markdown 语法残留、中文字体是否安装……
python scripts/typst_lint.py 文档.typ
python scripts/typst_lint.py chapters/*.typ --strict   # WARN 也视为失败
python scripts/typst_lint.py 文档.typ --no-fonts       # 跳过字体安装检查
```

`typst_build.py` 与 `typst_lint.py` 的退出码一致：`0` 成功 / 通过，`1` 编译失败或有 ERROR，`2` 参数或环境错误。`typst_doctor.py` 只读体检，退出码 `0` 完成 / `2` 参数错误。体检示例：`python scripts/typst_doctor.py`。

# 内容、配置要求与协议说明

## 模板一览

| 模板 | 类型 | 用法 | 说明与依赖 |
|---|---|---|---|
| `zh-report.typ` | 技术报告 | 思源（可商用）`assets/templates/zh-report.typ`／自用 `assets/templates/classic/zh-report.typ` | 封面、摘要、目录（罗马页码）、页眉、GB/T 7714 文献；双版本：顶层思源版（可商用）/ classic/ 自用版（原方正/本地字族回退 + Times）；依赖同目录 `refs.bib` |
| `zh-standard.typ` | 标准文书 | 思源（可商用）`assets/templates/zh-standard.typ`／自用 `assets/templates/classic/zh-standard.typ` | 参照国标规范版式（红色页首标识与红线、四边 24mm 版心）；一至四级标题编号自动生成，不要手打；`footer-style: "file"`（文档标题 + 第 x 页 共 x 页）或 `"gb"`（四号宋体 — x —）；双版本：顶层思源版（可商用可商用）/ classic/ 自用版；依赖 `@preview/pointless-size:0.1.2`（字号 `zh(n)` 映射见 [03-中文排版](references/03-中文排版.md) §2.7） |
| `zh-paper.typ` | 学术论文 | 思源（可商用）`assets/templates/zh-paper.typ`／自用 `assets/templates/classic/zh-paper.typ` | 题目、作者与单位、摘要、关键词、定理与证明环境、GB/T 7714 文献；双版本：顶层思源版（可商用）/ classic/ 自用版（原方正/本地字族回退 + Times）；依赖同目录 `refs.bib` |
| `zh-thesis.typ` | 学位论文 | 思源（可商用）`assets/templates/zh-thesis.typ`／自用 `assets/templates/classic/zh-thesis.typ` | 封面、版权声明、中英文摘要、目录、正文、致谢、参考文献；双版本：顶层思源版（可商用）/ classic/ 自用版（黑宋混排；拉丁字母由 Times New Roman 接管）；依赖同目录 `refs.bib` |
| `zh-magazine.typ` | 电子杂志风长文 | 思源（可商用）`assets/templates/zh-magazine.typ`／自用 `assets/templates/classic/zh-magazine.typ` | A4 竖版五页；内置 5 套主题色板，改 `THEME` 一处即可换肤；双版本：顶层思源版（可商用）/ classic/ 自用版；设计规则见 [12-版式设计](references/12-版式设计.md) |
| `zh-swiss-slides.typ` | 瑞士风幻灯片（16:9） | 思源（可商用）`assets/templates/zh-swiss-slides.typ`／自用 `assets/templates/classic/zh-swiss-slides.typ` | 960×540pt 八页；4 套单锚点色（`ikb` / `lemon` / `lemon-green` / `safety-orange`）；黑体单族双版本：顶层思源黑体版（可商用）/ classic/ 兰亭黑自用版、直角纯色、16 列栅格；设计规则与 S01–S21 骨架见 [12-版式设计](references/12-版式设计.md) |
| `zh-slides.typ` | 幻灯片（16:9） | 思源（可商用）`assets/templates/zh-slides.typ`／自用 `assets/templates/classic/zh-slides.typ` | 不依赖第三方包；双版本：顶层思源黑体版（可商用）/ classic/ 方正兰亭黑自用版（+ Arial） |
| `zh-notebook.typ` | 学习笔记/讲义 | 思源（可商用）`assets/templates/zh-notebook.typ`／自用 `assets/templates/classic/zh-notebook.typ` | 定理/定义/证明环境（计数器编号）、左色条笔记卡、概念卡、复习自测卡、章扉；3 套主题 `THEME` 换肤；双版本：顶层思源版（可商用）/ classic/ 方正版（书宋/黑体/楷体/小标宋） |
| `zh-timetable.typ` | 课程表/周计划（A4 横版） | 思源（可商用）`assets/templates/zh-timetable.typ`／自用 `assets/templates/classic/zh-timetable.typ` | 节次 × 星期网格、课程类型色块（讲授/实验/研讨/体育/其他）、图例行；`COURSES`/`SLOTS`/`DAYS` 数据驱动；双版本：顶层思源黑体版 / classic/ 兰亭黑版 |
| `zh-social-card.typ` | 社媒图文卡（3:5） | 思源（可商用）`assets/templates/zh-social-card.typ`／自用 `assets/templates/classic/zh-social-card.typ` | 小红书风知识卡：封面（tagline/作者胶囊）、编号胶囊标题、要点卡、页脚 chrome；3 套主题；一页一卡，`--ppi 150` 导 PNG 即发；双版本：顶层思源黑体字重分层 / classic/ 兰亭黑换族 |
| `zh-cv-timeline.typ` | 时间轴单栏简历（含 ATS 友好） | 思源 `assets/templates/zh-cv-timeline.typ`／自用 `assets/templates/classic/zh-cv-timeline.typ` | 日期左栏 + 圆点节点；`layout`/`measure` 按实测日期宽度决定时间轴或窄栏降级；`ligatures: false` 防 ATS 误读（原 ATS 模板已并入）；七主题、中英双语 |
| `zh-cv-data.typ` | 数据驱动双栏简历 | 思源 `assets/templates/zh-cv-data.typ`／自用 `assets/templates/classic/zh-cv-data.typ` | 一份 `CV` 字典 + `LAYOUT` 章节清单 + 主题注册表；WCAG AA 对比度守卫、字段与 id 校验；`#cv-doc` 可导入复用于多份定制；七主题 |
| `zh-cv-sidebar.typ` | 彩色侧栏双栏简历 | 思源 `assets/templates/zh-cv-sidebar.typ`／自用 `assets/templates/classic/zh-cv-sidebar.typ` | `page.background` 侧栏底色 + 头像位（纯 Typst 绘制）、技能胶囊、圆点评分、grid 自适应小标题横线；七主题 |
| `refs.bib` | 示例文献库 | — | 中文期刊、英文会议、专著、学位论文各一条，可直接替换 |

每个模板头部注释都写了调用参数与所需字体；字段说明与拆解见 [`references/10-范例库.md`](references/10-范例库.md)，版式设计方法与反模式见 [`references/12-版式设计.md`](references/12-版式设计.md)。

## 参考文档

| 文档 | 内容 |
|---|---|
| [`01-语言与语法.md`](references/01-语言与语法.md) | 三模式、标记全表、代码模式、数据类型、模块、语法陷阱 |
| [`02-样式与模板.md`](references/02-样式与模板.md) | set/show、选择器、context、counter/state/query、模板函数 |
| [`03-中文排版.md`](references/03-中文排版.md) | 字体、字号、缩进、标点、中英混排、标题、三线表、页眉页脚 |
| [`04-数学公式.md`](references/04-数学公式.md) | 公式语法、对齐、矩阵、编号、单位、符号 |
| [`05-表格图表.md`](references/05-表格图表.md) | table/grid、三线表、跨页、figure、子图、题注 |
| [`06-页面版式.md`](references/06-页面版式.md) | 页面、页眉页脚、封面、目录、分栏、模板结构 |
| [`07-引用与文献.md`](references/07-引用与文献.md) | label/ref、BibLaTeX、Hayagriva、GB/T 7714、多文献表 |
| [`08-包与生态.md`](references/08-包与生态.md) | Universe、包管理、离线、推荐包与版本 |
| [`09-编译与排错.md`](references/09-编译与排错.md) | CLI、错误分类、调试技巧、布局收敛、HTML 导出 |
| [`10-范例库.md`](references/10-范例库.md) | 可直接编译的完整范例与拆解 |
| [`11-写作规范.md`](references/11-写作规范.md) | 结构、标题、图表、数字、单位、标点、文献、AI 写作注意 |
| [`12-版式设计.md`](references/12-版式设计.md) | 设计五步、杂志/瑞士主题 token、双版本并存（顶层思源可商用 / classic/ 自用）与字族映射、字号音阶、行长行高、8pt 网格、版式骨架库、反模式、打磨评审与 Typst 版式坑 |
| [`13-测验与练习.md`](references/13-测验与练习.md) | 测验卷/练习册/备考指南体裁：填空横线组件、题干组件、选项排版、答案表、提示框字位分离、组卷检查清单 |
| [`14-简历版式与自适应.md`](references/14-简历版式与自适应.md) | 6 套 Universe 简历模板原始仓库学习拆解、四类骨架与自适应配平原则、选版决策树、反模式；§7 中文一页简历墨迹配平、孤行/拆词 `#box`、仿宋西文回退、多岗位单分支配置；§8 复刻既有版式与流式正文改造、单栏对齐、Typst 机制坑、多版本收敛 |
| [`typst-tutorial.typ`](tutorial/typst-tutorial.typ) | Typst 入门教程（Typst 写成，源码即示例）：快速上手 + 基础文档 + 学术写作 + Word→Typst 对照速查（四部分完整） |

## 目录结构

```text
typst-writing/
├── SKILL.md                  # 主技能文件：原则、路由、工作流、检查清单
├── README.md                 # 中文说明（本文件）
├── README.en.md              # English README
├── LICENSE                   # MIT 许可 + 第三方来源与字体授权说明
├── references/               # 14 份专题参考
│   ├── 01-语言与语法.md
│   ├── …
│   └── 14-简历版式与自适应.md
├── assets/
│   └── templates/            # 13 套中文模板 + refs.bib（每套含 classic/ 方正版）
└── scripts/
    ├── typst_build.py        # 编译 PDF / 导出 PNG
    ├── typst_lint.py         # 中文排版预检
    └── typst_doctor.py       # 环境与字体体检（只读）
```

## 环境要求

- **Typst**：0.13–0.15，示例按 0.15.2 验证。安装 `typst` CLI，或用 `pip install typst` 走 Python 回退。
- **Python 3.9+**：仅运行 `scripts/` 下的三个脚本时需要。
- **字体**：模板双版本并存——顶层 `assets/templates/` 是思源字族版（思源宋体/黑体，SIL OFL 1.1 可商用），`assets/templates/classic/` 是同名的原方正字族版（仅个人自用，商用需另行授权；不得删除或覆盖）。**选版按 `SKILL.md` 工作流第 0 步：本机长期自用默认方正版；从 GitHub 全新部署先跑 `python scripts/typst_doctor.py` 探测字体 + 询问用途，本机无对应方正字族或可能商用则用思源版。**思源缺失时安装：思源黑体 https://github.com/adobe-fonts/source-han-sans 、思源宋体 https://github.com/adobe-fonts/source-han-serif ；Noto Sans SC / Noto Serif SC 族名不同、不能顶替思源。**建议安装完整思源宋体字重（Regular/Medium/Bold）：系统常只带 Heavy(900)，会使正文整篇发黑并回退文楷；可解压 [09_SourceHanSerifSC.zip](https://github.com/adobe-fonts/source-han-serif/releases) 后设 `TYPST_FONT_PATHS=<字体目录>` 再编译，用 `python scripts/typst_doctor.py` 自检字重。**详见各模板头部注释与 [03-中文排版](references/03-中文排版.md) §2.1。
- **网络**：首次编译使用 `@preview` 包（如标准文书模板的 `pointless-size:0.1.2`）需要联网拉取，之后走本地缓存。

## 反馈与贡献

Issue、PR、模板投稿都欢迎：发现排错漏了哪类报错、哪个模板在某个字体环境下跑偏，或者你写了一份好用的 `.typ` 模板，都可以直接提。

如果它帮你把一份文档排对了，点个 Star 就是最好的支持。

## 协议

本仓库的原创内容（`SKILL.md`、`references/`、`scripts/`、`assets/templates/` 下的 Typst 代码与说明、README）采用 [MIT 许可](LICENSE)：可以自由使用、修改、分发与商用，保留版权声明即可。

几条边界写在 [LICENSE](LICENSE) 的「第三方来源与授权边界」里，这里先说清楚：

- **字体不随仓库分发**。模板只写字体名，编译前需自行安装并确认授权。方正字族中，个人非商业使用可按《方正字库家庭版用户许可协议》免费；商用需购买授权——方正官网的「免费商用字体」合集只收录方正书宋简体、方正楷体简体、方正仿宋简体、方正黑体简体 4 款，本仓库用的是它们的 GBK 版本，是否同样免费请向方正字库确认；方正小标宋、方正大标宋、方正兰亭系列不在免费范围内。思源宋体/黑体为 SIL OFL 1.1，可自由使用。
- **方法论有出处**。版式设计部分参考了 [guizang-ppt-skill](https://github.com/op7418/guizang-ppt-skill)（AGPL-3.0）与 [huashu-design](https://github.com/alchaincyf/huashu-design)（MIT）的方法，学位论文模板参考了 [pkuthss-typst](https://github.com/pku-typst/pkuthss-typst)（MIT）的结构；都是方法论与结构层面的参考，代码用 Typst 独立重写，未复制其源码或文档原文。中文教程与术语参考 [Typst 中文社区导航](https://typst.dev/)（MIT）。 学习笔记、课程表、社媒卡三套模板的体裁思想分别参考 chengsi、lambda-notes、neat-timetable（AGPL-3.0）、rewind-note；三套简历模板分别参考 altacv、basic-resume、golixp-resume-zh-cn、metronic、grotesk-cv、impressive-impression 的版式与自适应思想，七主题色值取自 golixp 原库，均为思想层面参考、代码与示例独立实现，详见 `LICENSE` 来源表。
- **依赖不打包**。`@preview` 包（如 `pointless-size:0.1.2`，MIT）在首次编译时由 Typst 包管理器下载，各自遵循原许可。

本仓库按 MIT「现状」提供，不构成法律意见；商用、出版前请自行核实字体与第三方内容的授权。

### 给其他维护者：什么情况下要改许可

现状：仓库整体 MIT。`references/12-版式设计.md`、`zh-magazine.typ`、`zh-swiss-slides.typ` 的版式方法论来自 [`guizang-ppt-skill`](https://github.com/op7418/guizang-ppt-skill)（AGPL-3.0），但只取了思想、方法与色值/版式编号，Typst 代码与中文表述都是独立重写，没有复制其源码或文档段落。

判断标准一句话：**搬思想不用改许可，搬表达要改**。

| 你要做的事 | 许可动作 |
|---|---|
| 调现有模板的数值、配色、字体，修 bug | 不用改 |
| 照 guizang 的版式思路，自己写新的 Typst 骨架 | 不用改 |
| 把 guizang 的 HTML/CSS/JS 逐段翻译或改写成 Typst | 受影响文件改为 AGPL-3.0；若与其余代码不可分割，整仓改为 AGPL-3.0 |
| 大段引用 guizang 的文档原文 | 同上，或改写为原创表述 |
| 引入 `huashu-design` / `pkuthss-typst`（均 MIT）的代码 | 不用改许可，但保留其版权与许可声明 |
| 新增第三方模板、字体、图片 | 在 `LICENSE` 的来源表里补一行：来源、许可、用途 |

真要改时的四步：① 根目录放 AGPL-3.0 全文（`LICENSE-AGPL`），或在 `LICENSE` 顶部说明分层许可；② 受影响文件头加 `// SPDX-License-Identifier: AGPL-3.0-or-later` 并注明来源；③ 同步 README「协议」节与 `LICENSE` 来源表；④ commit message 写明来源与许可变更。

字体同理：模板只写字体名、不分发字体文件。**不要**往仓库提交 `.ttf/.otf`，也不要把带方正字体的 PDF 强推上来（`.gitignore` 已排除 `*.pdf`）——那属于字体厂商的授权范围，MIT 覆盖不了。
