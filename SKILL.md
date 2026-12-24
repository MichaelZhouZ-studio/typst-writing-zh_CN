---
name: typst-writing
description: Typst 写作与排版的完整工作流、规范与范例库。凡是用 Typst 写中文/英文文档（论文、报告、标准文书、讲义、简历、幻灯片、书籍章节），或需要 Typst 语法速查、set/show 规则、中文排版（CJK 字体、首行缩进、标点、GB/T 7714 文献、国标规范文书版式）、公式、表格图、模板开发、Universe 包选型、编译排错时使用。Covers 版式设计（主题色 token、字号音阶、行长行高、8pt 网格、杂志/瑞士风版式骨架、打磨与评审）与 Typst 0.13–0.15: markup/code/math modes, styling and introspection, Chinese typography, math, tables/figures, page layout, bibliography, packages, and compile-time debugging.
agent_created: true
metadata:
  version: "1.1"
  targets: "Typst 0.13–0.15（示例按 0.15.2 验证）"
  official: "https://typst.app/docs/"
  chinese: "https://typst.dev/"
---

# Typst 写作与排版（typst-writing）

Typst 把「标记语言 + 脚本语言 + 数学排版」合成一套系统：日常写作像 Markdown，
需要自动化时能写函数、读数据、算布局，公式又能接近 LaTeX 的质量。
本 skill 的目标不是罗列 API，而是让写出来的文档**结构正确、样式可维护、中文排得对、交付前真的检查过**。

## 先记住五条

1. **先语义，后样式。** 标题用 `=`，图表用 `figure`，引用用 `@label`；不要把「图 1」「表 2」「[3]」手打进正文。
2. **样式只写一次。** 全局用 `set`，局部用 `show`，成套样式封装成模板函数；正文里不出现零散的 `#text(size: ...)`。
3. **中文先配置再写作。** `lang`、`region`、`font`、`par` 四件套没配好，后面写什么都是错的（见 [03-中文排版](references/03-中文排版.md)）。
4. **改一次，编译一次。** Typst 编译是毫秒到秒级，不要攒一堆错误再查；报错先看 [09-编译与排错](references/09-编译与排错.md)。
5. **编译成功 ≠ 排版正确，但也不必每改一字都截图。** 先用 Typst 的 `context` / `measure` / `layout` / `assert`、`#metadata` + `typst.query`、以及外部布局检查脚本做程序化断言；只在交付前或程序化判断不了时渲染 PNG 逐页目检。

## 任务路由：先读哪一份

| 你现在要做的 | 先读 | 再查 |
|---|---|---|
| 入门：第一次动手写 Typst | [Typst 入门教程](tutorial/typst-tutorial.typ) | [01-语言与语法](references/01-语言与语法.md) |
| 第一次写 / 语法记不清 | [01-语言与语法](references/01-语言与语法.md) | [10-范例库](references/10-范例库.md) |
| 调样式、写模板、做自动化 | [02-样式与模板](references/02-样式与模板.md) | [06-页面版式](references/06-页面版式.md) |
| 写中文文档（重点） | [03-中文排版](references/03-中文排版.md) | [11-写作规范](references/11-写作规范.md) |
| 公式、符号、单位 | [04-数学公式](references/04-数学公式.md) | [11-写作规范](references/11-写作规范.md) |
| 表格、图、子图、题注 | [05-表格图表](references/05-表格图表.md) | [01-语言与语法](references/01-语言与语法.md) |
| 页面、页眉页脚、封面、目录 | [06-页面版式](references/06-页面版式.md) | [02-样式与模板](references/02-样式与模板.md) |
| **版式设计**：主题色、字号音阶、行长、网格、骨架、打磨与评审 | [12-版式设计](references/12-版式设计.md) | [06-页面版式](references/06-页面版式.md)、[03-中文排版](references/03-中文排版.md) |
| 参考文献、交叉引用 | [07-引用与文献](references/07-引用与文献.md) | [11-写作规范](references/11-写作规范.md) |
| 选包、装包、离线 | [08-包与生态](references/08-包与生态.md) | [09-编译与排错](references/09-编译与排错.md) |
| 报错、字体缺失、布局不收敛 | [09-编译与排错](references/09-编译与排错.md) | [03-中文排版](references/03-中文排版.md) |
| 要一份能改的成品 | `assets/templates/` | [10-范例库](references/10-范例库.md) |
| **简历 / CV**（按内容密度、是否需要侧栏/数据驱动选版） | [14-简历版式与自适应](references/14-简历版式与自适应.md) | `assets/templates/zh-cv-timeline.typ` / `zh-cv-data.typ` / `zh-cv-sidebar.typ`（三套共用七主题） |
| 写规范版式的标准文书（通知、申请、说明、函件等） | `assets/templates/zh-standard.typ` | [10-范例库](references/10-范例库.md) §4 |
| 电子杂志风长文 / 深度报告（暖纸主题、大引用、数据大字报） | `assets/templates/zh-magazine.typ` | [12-版式设计](references/12-版式设计.md) §2、§6 |
| **测验卷、练习册、备考指南、题库**（填空横线、题干、选项、答案表） | [13-测验与练习](references/13-测验与练习.md) | [05-表格图表](references/05-表格图表.md)、[12-版式设计](references/12-版式设计.md) §6.11 |
| 瑞士国际主义风 16:9 幻灯片（单锚点色、直角纯色、16 列栅格） | `assets/templates/zh-swiss-slides.typ` | [12-版式设计](references/12-版式设计.md) §2.2、§6.10 |
| 学位论文（封面/声明/中英文摘要/目录/章节/三线表/文献） | `assets/templates/zh-thesis.typ` | [10-范例库](references/10-范例库.md) §4、[12-版式设计](references/12-版式设计.md) §6.9 |

> 不要一上来通读全部参考。先按上表读一份，写完立刻编译；遇到具体问题再查第二份。

## 最小可用骨架（中文，复制即用）

```typst
#set document(
  title: "文档标题",
  author: "<称呼>",  // 取法见工作流 0.5 步：个人文档用偏好称呼，其他项目按文档内容填
  description: "一句话说明文档主题",
  keywords: ("关键词一", "关键词二"),
)  // 四项都要写：分别对应 PDF 属性栏的标题 / 作者 / 主题 / 关键字
#set page(
  paper: "a4",
  margin: (x: 2.6cm, y: 2.54cm),
  numbering: "1",
)
#set text(
  lang: "zh",
  region: "CN",
  font: ("Source Han Serif", "Source Han Serif SC"),  // 思源宋体（可商用）；方正自用（本机偏好）可换 "FZShuSong-Z01"，选版见工作流第 0 步
  size: 10.5pt,
)
#set par(
  justify: true,
  leading: 0.8em,
  first-line-indent: (amount: 2em, all: true),
  spacing: 0.7em,
)
#set heading(numbering: "1.1")
#show heading: set text(font: ("Source Han Sans", "Source Han Sans SC"))  // 思源黑体；方正自用可换 "FZHei-B01"
#show heading: set text(cjk-latin-spacing: none)

= 引言

中文正文。英文与数字 123 会自动处理中西文间距，不要在源码里手动加空格。

== 研究背景

#lorem(30)

= 方法

#figure(
  table(
    columns: 3,
    stroke: none,
    table.hline(),
    table.header([名称], [数量], [备注]),
    table.hline(stroke: 0.5pt),
    [甲], [1], [第一项],
    [乙], [2], [第二项],
    table.hline(),
  ),
  caption: [三线表示例],
) <tab:demo>

如@tab:demo 所示，数据符合预期。
```

这份骨架没有封面、目录和文献；需要完整成品时，**双版本并存**：顶层 `assets/templates/` 是同名 13 套思源字族版（可商用），`assets/templates/classic/` 是原方正字族版（个人自用）。两个版本都不得删除或互相覆盖；**选版按工作流第 0 步（本机自用默认方正版；全新部署先探测字体，无方正字体则思源版）**；字族映射见 [03-中文排版](references/03-中文排版.md) §2.1 与 [12-版式设计](references/12-版式设计.md) §3。

## 三模式速查

| 模式 | 进入方式 | 用途 | 例子 |
|---|---|---|---|
| 标记 Markup | 默认 | 正文、标题、列表 | `= 标题`、`*粗*`、`- 项` |
| 代码 Code | `#` 或代码块 | 变量、函数、逻辑 | `#let x = 1`、`#(1 + 2)` |
| 数学 Math | `$...$` | 公式 | `$x^2 + y^2 = z^2$` |

切换规则只有一句话：**在标记里用 `#` 进入代码；在代码里用 `[...]` 回到标记；用 `$...$` 进入数学。**
进入代码后，同一条表达式内不需要重复 `#`。

```typst
#let name = "Typst"
#let greeting(who) = [你好，#who！]

#greeting(name)

#let items = (1, 2, 3)
#for x in items [第 #x 项 ]
```

## 最常用的写法（先会这些就够写 80%）

| 要做的事 | 写法 |
|---|---|
| 一级/二级标题 | `= 标题` / `== 小节` |
| 粗体/斜体 | `*粗体*` / `_斜体_` |
| 无序/有序列表 | `- 项` / `+ 项` |
| 术语表 | `/ 术语：解释` |
| 引用块 | `> 引文` |
| 行内代码/代码块 | `` `code` `` / 三个反引号围栏 |
| 链接 | `https://typst.app` 或 `#link("...")[文字]` |
| 标签/引用 | `= 标题 <sec:intro>` / `@sec:intro` |
| 脚注 | `正文#footnote[脚注内容]` |
| 行内/行间公式 | `$x$` / `$ x $`（两侧留空格即成块） |
| 换行不分段 | 行尾 `\` |
| 不换行空格 | `~` |
| 注释 | `// 单行` / `/* 多行 */` |
| 插入图片 | `#image("fig/a.png", width: 80%)` |
| 带题注的图 | `#figure(image("a.png"), caption: [说明]) <fig:a>` |
| 表格 | `#table(columns: 3, [a], [b], [c])` |
| 目录 | `#outline(title: [目录], depth: 2)` |
| 参考文献 | `#bibliography("refs.bib", style: "gb-7714-2015-numeric")` |
| 分页/分栏 | `#pagebreak()` / `#columns(2)[...]` |

## 中文排版默认值（为什么是这些数）

| 项目 | 推荐值 | 理由 |
|---|---|---|
| 语言/地区 | `lang: "zh", region: "CN"` | 启用中文断行、标点压缩、正确引号；繁体用 `"TW"` |
| 正文字体 | 思源版（顶层）：`("Source Han Serif SC", "Source Han Serif")`；方正版（`classic/`）：`FZShuSong-Z01`（方正书宋_GBK）。方正版仿宋块用 `((name: "Times New Roman", covers: "latin-in-cjk"), "FZFangSong-Z02")` | 双版本并存，按工作流第 0 步选目录；思源版无仿宋字族，用宋体常规替代；只有方正版仿宋块里的英文/数字用 Times New Roman |
| 字号 | 10.5pt（五号）或 12pt（小四） | 中文打印常用字号 |
| 行距 | `leading: 0.75em–0.85em` | 行高 ≈ 字号 + leading；0.8em 约等于 1.8 倍行距 |
| 首行缩进 | `(amount: 2em, all: true)` | 中文每段缩进两字，首段也缩进 |
| 对齐 | `justify: true` | 中文两端对齐；纯英文可改 `false` |
| 段间距 | `spacing: 0.5em–0.8em` | 书籍可设 0，报告留一点 |
| 中英间距 | `cjk-latin-spacing: auto`（默认） | 自动加 1/4 空隙，**不要手打空格** |
| 标题字体 | 思源版（顶层）：`("Source Han Sans SC", "Source Han Sans")`；方正版（`classic/`）：`FZHei-B01`（方正黑体_GBK） | 方正版靠换字族（方正 weight 均 400）；思源版有真实字重，可加 `weight: "bold"`；见 [03](references/03-中文排版.md) §2.5 |
| 图表题注 | 表题在上、图题在下 | 用 `figure.caption(position:)` 控制 |

## 十四条硬规则（违反就会返工）

1. **不要用空格、回车、空行做布局。** 用 `#v()`、`#h()`、`#grid()`、`#align()`、`#block()`。
2. **不要手写编号。** 图表、公式、章节、文献全部用计数器或 `@ref`；手写编号一改就全错。
3. **不要把样式散落在正文。** 一段一个 `#text(size: 9pt)` 的文档无法维护；统一进 `set`/`show` 或模板。
4. **`\` 只是换行，不是分段。** 分段用空行；连续两个 `\` 不会产生空行。
5. **中文里不要手动加中英文空格。** Typst 的 `cjk-latin-spacing` 已经处理；手加会变成双倍空隙。引用写成 `如@fig:x 所示`：`@` 前不加空格，后面必须加空格或标点，否则 `@fig:x所示` 会把汉字吞进标签名（见 [07](references/07-引用与文献.md)）。
6. **标记模式调用函数必须带 `#`。** `text(red)[x]` 是正文文字，`#text(red)[x]` 才是调用。
7. **内容用 `[...]`，不要用 `"..."`。** 字符串不是内容；`#text("红色")` 会报类型错误。
8. **路径用 `/`，不要用 `\`。** Typst 0.15 起禁止反斜杠路径；`"fig\\a.png"` 会失败。
9. **引用前先有编号。** 公式要 `#set math.equation(numbering: "(1)")`，标题要 `#set heading(numbering: ...)`，否则 `@label` 报错。
10. **不要搬运 LaTeX/Word 命令。** `\section{}`、`\textbf{}`、`**加粗**` 都不是 Typst 语法。
11. **行距、段距只用 `em`，禁止绝对 `pt` 硬编码；自定义组件不得覆盖模板的固定行距网格。** `leading: 5.2pt` 在换字号后会把整页挤成一团（实测翻车：题干组件覆盖 zh-standard 28pt 网格）；组件内确需局部行距用 em 值且只包住组件自身（见 [03](references/03-中文排版.md) §3.2）。
12. **表格里的文字也是正文：默认与正文字号一致。** 不要随手 `set text(size: 8.8pt)` 造成表内表外两种字号；数据密集的长表如需缩小，全文统一降一档（如正文 12pt → 表格 10.5pt），并在模板层一次性设定（见 [05](references/05-表格图表.md) §2.3）。
13. **每份 `.typ` 都要写全文档属性。** 用本技能创建的文档，无论用模板还是从零写、模板有没有参数，都必须有 `#set document(title: ..., author: ..., description: ..., keywords: ...)`，对应 PDF 属性栏的标题 / 作者 / 主题 / 关键字；缺一项那一栏就是空的。`title` 填文档标题而非文件名；`author` 个人文档填偏好称呼（工作流 0.5 步），其他项目按文档内容填；`description` 一句话概括主题；`keywords` 给 3–6 个词；模板写死占位值的改成真实内容。创建程序由 Typst 自动写，制作工具由 `scripts/typst_build.py` 编译时自动补（直接 `typst compile` 会留空）。
14. **内容会被用户人工增删时，正文一律流式，绝对定位只锚定装饰元素。** 逐行 `place(y)` 排正文会让任何增删连锁造成重叠或留白；正文用 `section()` / `entry()` / `bullet()` 等流式块 + 少数全局节奏参数（`par(leading)`、条目间距）控制，绝对坐标只留给顶栏 / 底栏 / 水印 / 照片这类与内容无关的锚点。只有内容固定且明确要求像素级 1:1 复刻时才用坐标版，并先问清参照系与验收粒度（见 [14](references/14-简历版式与自适应.md) §8）。

## 工作流（照做，不要跳步）

### 0. 首次调用：按部署来源定字族分支

模板按目录分双版本并存，选的是**文件**而不是改字体参数：顶层 `assets/templates/` 是思源字族版（SIL OFL 1.1 可商用），`assets/templates/classic/` 是方正字族版（仅个人非商业自用，商用需另行授权）。**两个场景的默认刚好相反，先判部署来源，不要凭空套用某一个"默认"：**

| 部署来源 | 判定 | 字族分支 |
|---|---|---|
| **本机长期自用** | 已确认是本人在本机持续自用、字体环境已知（本机偏好，2026-12-21 明确） | **直接用 `assets/templates/classic/` 方正版**，不必每次询问 |
| **从 GitHub 全新部署** | 刚 clone / 下载、换机器、或来源与字体环境不明 | **先探测 + 询问，默认思源版**（见下） |

**从 GitHub 全新部署的判定步骤：**

1. 先跑 `python scripts/typst_doctor.py`（或 `typst fonts`）读取本机是否装有对应方正字族，并确认用途（自用 / 可能商用）；
2. 按结果分支：
   - **可能商用 / 对外交付** → 顶层 `assets/templates/` 思源版（方正商用需另行授权）。
   - **自用且本机有对应方正字族** → `assets/templates/classic/` 方正版。
   - **自用但本机无对应方正字族** → 顶层 `assets/templates/` 思源版（硬用方正版会豆腐块回退）。
   - **无法询问 / 用户未回答 / 探测不出** → 顶层 `assets/templates/` 思源版（安全默认），不要自行改用 classic/。

**通用约束：**

- 本机自用的方正版默认仅限本人非商业自用；同一场景若改为对外交付 / 商用，按上表切换到思源版。
- 不得删除或覆盖 classic/ 方正模板；两版同名并存，分别维护；classic/ 与文件名保持中性，字族授权说明写在文件内部头注。
- 缺思源字体时引导安装：思源黑体 <https://github.com/adobe-fonts/source-han-sans>、思源宋体 <https://github.com/adobe-fonts/source-han-serif>（Noto Sans SC / Noto Serif SC 与思源同源但族名不同，不能顶替）。
- 交付前跑字体检查：`python scripts/typst_lint.py assets/templates/<模板>.typ`（顶层思源版）或 `python scripts/typst_lint.py assets/templates/classic/<模板>.typ`（classic 自用版）。

### 0.5 称呼偏好与文档属性（`#set document`）

每份文档都要填全文档属性（标题 / 作者 / 主题 / 关键字），否则导出的 PDF 属性栏对应栏就是空的。

1. **先读偏好**：动手前读本技能目录下的 `preferences.local.json`（与 `SKILL.md` 同目录；已写进 `.gitignore`，只留在本机、不提交）。
2. **本设备第一次调用**（文件不存在）：只问这一次——「你愿意被怎么称呼？」——把回答写入该文件：`{"preferred_name": "<称呼>", "updated": "YYYY-MM-DD"}`。之后不要再问。
3. **每份文档都必须写全**：所有用本技能创建的 `.typ`——不管用模板还是从零写、模板有没有参数——都必须有 `#set document(title: ..., author: ..., description: ..., keywords: ...)`；模板有参数就传，没有就自己补一行；模板写死了占位值（`"作者"` / `"姓名"` / `"编辑部"` / `"typst-writing"` 等）就改成真实内容。字段与 PDF 属性栏的对应：

   | PDF 属性栏 | `#set document` 字段 | 填什么 |
   |---|---|---|
   | 标题 | `title` | 文档标题，不是文件名 |
   | 作者 | `author` | 个人文档用偏好称呼（第 1–2 步）；论文 / 简历 / 公文等按文档内容填 |
   | 主题 | `description` | 一句话说明文档讲什么（由正文内容概括） |
   | 关键字 | `keywords` | 3–6 个关键词，`("词1", "词2")` |
   | 创建程序 | 无对应字段 | Typst 自动写 `Typst x.y.z`，不用管 |
   | 制作工具 | 无对应字段 | 用 `python scripts/typst_build.py` 编译时自动补（PyMuPDF 增量写入 `/Producer`，值同创建程序）；直接 `typst compile` 会空着 |

   前四项缺任何一项，导出的 PDF 属性栏对应栏就是空白。
4. **其他项目按内容填**：文档本身已有明确作者时以文件内容为准，不要硬塞个人称呼——论文 / 简历的作者栏、报告署名、公文发文机关、替他人或机构排版的稿子、模板示例，都按文档里的作者填（公文填发文机关，不填个人）。
5. **兜底**：文档里也看不出作者、又没有偏好文件可用时，再问用户；用户改口称呼，就更新 `preferences.local.json`。

### 1. 先定规格

写之前先回答：文档类型（论文/报告/讲义/简历/幻灯片）、纸张与版心、字号行距、单双栏、是否中文、是否需要目录/页眉/文献。
规格不清就先看 `assets/templates/` 里最接近的一份，改它比从零写快。

**复刻 / 改版式 / 多版本任务先多问三句**（详见 [14](references/14-简历版式与自适应.md) §8）：

- **参照系与验收粒度**：照哪一页 / 哪张图 / 哪套模板？验收是「语义相似」还是「像素 1:1 对齐」？交付几份——并排展示的中英两份是两份独立文档，不是一份双栏。
- **内容会不会被人工增删**：会 → 正文一律流式，绝对定位只留装饰锚点；不会且要求坐标级复刻再用坐标版。
- **多版本并行**：先定唯一交付版，其余明确留档；共用字体映射、图标与照片只保留一份来源，避免版本漂移。

### 2. 搭语义骨架

先只写标题层级、图表占位、公式编号、文献引用键，**不写样式**：

```typst
= 引言
== 背景
= 方法
#figure(..., caption: [...]) <fig:pipeline>
如@fig:pipeline 所示……
= 实验
= 结论
```

### 3. 配全局样式

把字体、页面、段落、标题、图表题注一次性配好，再填内容。中文务必先配 [03](references/03-中文排版.md) 的四件套。

### 4. 填内容

按 [11-写作规范](references/11-写作规范.md) 写：一段一意、标题平行、图表先引用后出现、数字单位统一、术语一致。

### 5. 编译并修错

```bash
python scripts/typst_build.py 文档.typ
```

脚本会优先调用本机 `typst` CLI；没有 CLI 时回退到 Python 的 `typst` 包（`pip install typst`）。
先消灭 error，再处理 warning（字体、未定义引用、布局不收敛）。

### 6. 程序化自检（优先，不要改一点截一堆图）

Typst 是编程排版语言，能用代码知道位置和尺寸，就不该退回“改字→截图→肉眼比对”的 Word 流程：

- **编译即检查**：每次改完先编译；页数、字体缺失、未知变量、溢出报错都比截图快。
- **用 `assert` 守约束**：`#assert(条件, message: "…")` 可直接把版式硬约束写进文档（如页数、宽度上限、间距关系），违反时编译失败。
- **用 `measure` / `layout` / `context` 量尺寸**：先量文本宽高、行盒、剩余高度，再决定是否改字号/间距；不要靠猜。
- **用 `#metadata` + `typst.query` 导出计算结果**：给关键节点挂 label，把 `measure` 得到的数值塞进 metadata，Python 读取 JSON 后断言（例如“板块间距相等”“上下留白在 14±0.35mm”“右边界 ≤ 204.3mm”）。
- **用外部脚本替代肉眼**：能通过 `PIL` 读像素、查边界、比间距的，写进 `check_layout.py` 这类脚本；同一套检查反复复用。
- **只在必要时看 PNG**：交付前、首次定版、或程序化检查发现异常时，导出 PNG 逐页看一次即可；不要每改一个字、每个小注释都截图确认。
- **单页/多页与溢出**：先看编译后的页数和末页内容；需要逐页确认孤行、字体回退、图表错位时再渲染。

### 7. 视觉验收（交付前/必要时）

用 `--png` 导出后逐页看，至少检查：

- 有没有文字/表格溢出到页边距外；
- 中文有没有变成豆腐块或奇怪的默认字体；
- 标题编号是否连续、层级是否跳级；
- 图表编号与题注位置是否正确，正文是否先引用后出现；
- 公式编号是否连续，变量是否斜体、单位是否正体；
- 页眉页脚、目录页码是否正确；
- 有没有孤行（标题在页底、正文在下一页）和难看的断行。

### 8. 交付

交付 PDF + `.typ` 源文件 + 用到的字体清单（或字体文件路径）+ 编译命令。
如果用了 `@preview` 包，写明包名和版本；换机器时版本漂移会改变排版。

## 版式设计：从“排对”到“排好”

内容排对只完成一半。当用户要求“做好看 / 有设计感 / 像杂志或发布会 PPT”时，先按 [12-版式设计](references/12-版式设计.md) 的五步走，**不要先挑字体或堆渐变**：

1. **内容类型** → 长文阅读 / 数据密集 / 营销大字 / 一屏一句，决定比例与骨架（杂志 A4 或瑞士 16:9）。
2. **语言构成** → 纯中文 / 中西混排，决定字族分支与行高（中文在对应比例上 +0.2）。
3. **风格温度** → 安静 / 中性 / 大胆；**一份文档只用一套主题与一种高亮色**，不中途换肤、不混搭。
4. **网格与间距** → 12 列（文档）/ 16 列（幻灯片）+ 一条 8pt 间距阶梯；页面里不写裸 hex，只引用语义 token（`T.paper` / `T.ink` / `T.accent` …）。
5. **字号与行长** → 从正文按 1.2–1.5 的音阶推标题，层级 ≤ 5 档；中文正文行长 22–38 字/行，行高 1.6–2.0；主标题左对齐、kicker 在标题上方。

| 想做的成品 | 直接改这份模板 | 设计规则 |
|---|---|---|
| 电子杂志风长文 / 年度报告 / 深度特稿 | `assets/templates/zh-magazine.typ` | 5 套暖纸主题、宋体位标题与正文 + 黑体位标签（顶层思源默认 / classic/ 自用版并存）、数据大字报、大引用、三/四栏栅格、页脚 chrome；见 12 §2.1、§6 |
| 瑞士国际主义风 16:9 幻灯片 | `assets/templates/zh-swiss-slides.typ` | 960×540pt、单锚点色 4 预设、黑体单族双版本：顶层思源黑体版（可商用）/ classic/ 兰亭黑自用版、直角纯色、S01–S21 登记骨架、页眉页脚 chrome；见 12 §2.2、§6.10 |
| 学位论文初稿 | `assets/templates/zh-thesis.typ` | 封面/声明/中英文摘要/目录/章节正文/致谢/GB/T 7714 文献；黑宋混排双版本：顶层思源版（可商用）/ classic/ 方正原版 + 仿宋块 Times；见 12 §6.9 |
| 学习笔记 / 课程讲义 / 读书笔记 | `assets/templates/zh-notebook.typ` | 定理/定义/证明环境、笔记卡、概念卡、复习自测卡、章扉；3 套主题；双字族版本；组件细节见 [13-测验与练习](references/13-测验与练习.md) §5 与 12 §6.11 |
| 课程表 / 值班表 / 周计划 | `assets/templates/zh-timetable.typ` | A4 横版节次网格、课程类型色块、图例；`COURSES`/`SLOTS`/`DAYS` 数据驱动；双字族版本 |
| 小红书风知识卡 / 要点卡 | `assets/templates/zh-social-card.typ` | 3:5 一页一卡：封面组件、编号胶囊标题、要点卡、页脚 chrome；3 套主题；PNG 导出即发 |

**设计反模式（见到就改）**：顶部中文大标题居中；kicker 与标题左右并排；每一页都是“标题 + 三张圆角卡”；渐变 / 发光 / 投影 / 圆角 / 半透明；一页多种高亮色；`weight: "bold"` 假粗体或机械斜体；正文铺满 A4 版心、行距 1.2 倍。

**打磨与评审**：导出 PNG 逐页看，用“眯眼测试”确认最先跳出的是不是最重要的信息，用“删一件测试”去掉多余装饰；每轮只改最伤的 3 处。评审输出按 **Keep / Fix / Quick Wins** 三段写，禁止只说“高级、大气”。完整规则与 Typst 0.15.2 踩坑表见 [12-版式设计](references/12-版式设计.md) §7–§9。

## 报错急救表

| 报错关键词 | 多半是 | 怎么办 |
|---|---|---|
| `unknown variable` | 拼写错、没 `import`、标记里漏了 `#` | 查拼写；`#import`；函数调用前加 `#` |
| `expected content, found string` | 把 `"..."` 当正文传给内容参数 | 改 `[...]`，或 `text("...")` |
| `unclosed delimiter` | `[` `]`、`{` `}`、`(` `)` 不配对 | 从报错行往前找最近的未闭合符号 |
| `no such label` | 标签不存在/拼错/被条件分支跳过 | 搜 `<label>`；确认该元素一定被渲染 |
| `cannot reference equation without numbering` | 公式没编号 | `#set math.equation(numbering: "(1)")` |
| `unknown font family` | 字体名错/未安装 | `typst fonts` 查名；装字体；加回退列表 |
| `file not found` | 相对路径基准错 | 路径相对 `.typ` 文件；必要时 `--root` |
| `package not found` | 包名/版本错/没网 | 查 Universe；用缓存或 `--package-path` |
| `layout did not converge` | `context`/`measure`/`state` 形成循环 | 去掉自引用；把测量移出被测量内容 |
| `maximum function call depth` | 无限递归 | 加终止条件；检查函数是否调用自身 |
| `unexpected argument` | 参数名/参数位置错 | 查该函数的参考页；注意命名参数用 `:` |

更完整的错误清单和调试方法见 [09-编译与排错](references/09-编译与排错.md)。

## 包选型（按需，不要一上来堆包）

| 需求 | 包 | 说明 |
|---|---|---|
| 画流程图/几何图 | `@preview/cetz` | 程序化绘图，学习曲线中等 |
| 复杂表格（合并单元格、跨页表头） | `@preview/tablex` | 内置 `table` 不够用时再用 |
| 图表按章编号 | `@preview/i-figured` | 图 1.1、表 2.3、公式 (3.1) |
| 幻灯片 | `@preview/touying` | 功能最全；简单场景也可不用包 |
| 代码块行号/文件名/高亮 | `@preview/codly` | 2.x 需要 Typst 0.15+ |
| 定理环境 | `@preview/theorion` | 定理、引理、证明成套 |
| 算法伪代码 | `@preview/algo` / `@preview/lovelace` | 按语法风格选 |
| 中文源码换行去空格 | `@preview/cjk-unbreak` | 也可用 show regex 自己写 |
| 宋体伪粗体 | `@preview/cuti` | 宋体/黑体没有粗体字形时 |
| 图标 | `@preview/fontawesome` | 常用图标 |

版本会变，引用前先查 [Universe](https://typst.app/universe) 或 [08-包与生态](references/08-包与生态.md)。

**遇到没排过的体裁，先上 Universe 学思想**：拿到没写过的体裁（课程表、社媒卡、笔记、简历、海报……），先去 [Typst Universe](https://typst.app/universe) 搜 2–3 个同类模板，通读其组件拆解（怎么分栏、怎么定色、怎么做封面），取其版式思想；然后按本 skill 的内核（双字族版本、语义 token、字位函数、行距网格）独立实现——**学思想不抄代码**，既避免许可问题，也保证风格与仓库一致。学习来源与许可判断见 `LICENSE` 来源表。

## 交付前检查清单

- [ ] `typst compile` 零 error；warning 已逐条判断（字体、引用、收敛）。
- [ ] 中文字体真实存在，未出现 `unknown font family`；正文不是默认回退字体。
- [ ] 中文标点全角；破折号 `——`、省略号 `……`、书名号 `《》` 正确。
- [ ] 每段首行缩进 2 字符（含首段）；行距、段距统一。
- [ ] 标题编号连续、层级不跳级；目录页码与正文一致。
- [ ] 图表编号连续；表题在上、图题在下；正文先引用后出现；**表内文字与正文同字号（或全文统一降一档），无表内表外两种字号**。
- [ ] 公式编号连续；变量斜体、单位正体；行间公式后没有多余缩进。
- [ ] 参考文献格式统一（GB/T 7714 或其他指定样式），正文引用无遗漏。
- [ ] 页眉页脚、封面、目录、页码（罗马/阿拉伯）正确。
- [ ] 程序化检查已通过（编译无 error、`assert`/`measure`/`query` 或布局脚本全部通过）；交付前逐页看过 PNG，无溢出、无孤行、无图表错位（不要每改一字都重新截图）。
- [ ] 复刻 / 改版式：已确认参照系与验收粒度（语义 vs 像素）、交付份数与内容边界；正文为流式块（若内容可能被人工增删），绝对定位仅装饰锚点；单栏板块行宽一致（日期 / 右缘对齐）。
- [ ] 多版本并行：已指定唯一交付版，共用字体与素材单一来源，留档版本未继续改动。
- [ ] 版式：只用一个主题/单锚点色；字号层级 ≤ 5 档且眯眼测试主角正确；正文行长 22–38 字、行高与行长匹配；间距落在同一 8pt 阶梯；无渐变/圆角/投影/每页三卡等反模式（见 [12-版式设计](references/12-版式设计.md) §10）。
- [ ] 字体双版本：所用模板版本与工作流第 0 步的部署来源判定一致（本机长期自用 → `assets/templates/classic/` 方正版；从 GitHub 全新部署 → 先探测字体 + 询问，无方正字体或可能商用用顶层思源版）；classic/ 方正模板未被删除或覆盖；思源版只用 Source Han 族名、不混系统字体，方正版保留原方正族名与版式；方正版仿宋_GBK 字块里的英文/字母走 Times New Roman；`strong` / `emph` 在方正版靠换字族、在思源版可用真实字重，不用假粗斜。
- [ ] 源文件无 `TODO`、占位文字、注释掉的旧版本。
- [ ] 文档属性已填全：`#set document(title: ..., author: ..., description: ..., keywords: ...)` 四项齐全；`title` 是文档标题而非文件名；`author` 不是「作者 / 姓名 / 编辑部 / typst-writing」这类占位——个人文档用偏好称呼，其他项目按文档内容填（工作流 0.5 步）；`description` 一句话概括主题；`keywords` 3–6 个词；用 `scripts/typst_build.py` 编译时制作工具栏也会自动补上。
- [ ] 交付物包含 PDF、源文件、字体/包版本说明。

## 参考文件

1. [01-语言与语法](references/01-语言与语法.md)：三模式、标记全表、代码模式、数据类型、模块、语法陷阱。
2. [02-样式与模板](references/02-样式与模板.md)：set/show、选择器、context、counter/state/query、模板函数。
3. [03-中文排版](references/03-中文排版.md)：字体、字号、缩进、标点、中英混排、标题、三线表、页眉页脚。
4. [04-数学公式](references/04-数学公式.md)：公式语法、对齐、矩阵、编号、单位、符号。
5. [05-表格图表](references/05-表格图表.md)：table/grid、三线表、跨页、figure、子图、题注。
6. [06-页面版式](references/06-页面版式.md)：页面、页眉页脚、封面、目录、分栏、模板结构。
7. [07-引用与文献](references/07-引用与文献.md)：label/ref、BibLaTeX、Hayagriva、GB/T 7714、多文献表。
8. [08-包与生态](references/08-包与生态.md)：Universe、包管理、离线、推荐包与版本。
9. [09-编译与排错](references/09-编译与排错.md)：CLI、错误分类、调试技巧、布局收敛、HTML 导出。
10. [10-范例库](references/10-范例库.md)：可直接编译的完整范例与拆解。
11. [11-写作规范](references/11-写作规范.md)：结构、标题、图表、数字、单位、标点、文献、AI 写作注意。
12. [12-版式设计](references/12-版式设计.md)：设计五步、杂志/瑞士主题 token、双版本并存目录（顶层思源默认 / classic/ 自用）与字族映射、字号音阶、行长行高、8pt 网格、版式骨架库、反模式、打磨与评审、Typst 版式坑。
13. [13-测验与练习](references/13-测验与练习.md)：测验卷/练习册/备考指南体裁——填空横线 `blank()` 组件、题干组件、选项排版、答案表、提示框字位分离（标题黑体位+内容楷体位）、组卷检查清单。
14. [14-简历版式与自适应](references/14-简历版式与自适应.md)：6 套 Universe 简历模板的原始仓库学习拆解、四类互补骨架、layout/measure 自适应配平、对比度守卫、中英双语与选版决策树；附中文一页简历墨迹配平、孤行/拆词 `#box`、仿宋西文回退与多岗位单分支配置实战（§7），以及复刻既有版式、流式正文改造、单栏对齐、Typst 机制坑与多版本收敛（§8）。

模板：`assets/templates/zh-report.typ`（技术报告）、`zh-standard.typ`（标准文书）、`zh-paper.typ`（学术论文）、`zh-slides.typ`（幻灯片）、`zh-thesis.typ`（学位论文）、`zh-magazine.typ`（电子杂志长文）、`zh-swiss-slides.typ`（瑞士风幻灯片）、`zh-notebook.typ`（学习笔记/讲义）、`zh-timetable.typ`（课程表/周计划，A4 横版）、`zh-social-card.typ`（社媒图文卡，3:5）、`zh-cv-timeline.typ`（时间轴单栏简历，已并入 ATS 友好特性）、`zh-cv-data.typ`（数据驱动双栏简历）、`zh-cv-sidebar.typ`（彩色侧栏双栏简历）。每套模板在 `assets/templates/classic/` 下有同名方正字族自用版。

**简历选版**：ATS/自动筛选或经历密集需时间线 → `zh-cv-timeline`（单栏、`ligatures:false`）；一份数据生成多份定制 → `zh-cv-data`；有头像/技能标签面向人眼初筛 → `zh-cv-sidebar`。三套共用七主题 `THEME = "teal" | "ivory" | "clay" | "pine" | "graphite" | "print" | "bloom"`（色值取自 golixp 原库主题），均支持 `LANG = "zh" | "en"` 与内容自适应，行距 `0.65em`（实测 1.25–1.55 倍）、列表项距 `6pt`，内容增减不靠手工配平；详见 [14-简历版式与自适应](references/14-简历版式与自适应.md)。
脚本：`scripts/typst_build.py`（编译/导出 PNG）、`scripts/typst_lint.py`（中文排版预检）、`scripts/typst_doctor.py`（环境与字体体检，只读）。

**标准文书模板（`zh-standard.typ`）速用**：在文件顶部调用 `#show: standard.with(title: ..., issuer: ..., doc-number: ..., recipient: ..., signer: ..., date: ..., footer-style: ...)`，正文直接用 `= / == / === / ====` 写一至四级标题（编号“一、/（一）/1./（1）”由模板生成，不要手打）；**新建文档先问用户页脚样式**：`footer-style: "file"`（小五黑体文档标题 + 小五楷体“第 x 页 共 x 页”）或 `"gb"`（四号宋体“— x —”，单页居右、双页居左）。`title` 含 `#linebreak()` 时必须另给 `doc-title` 传不含换行的纯文本标题。字体双版本：顶层 `assets/templates/zh-standard.typ` 是思源版（思源宋体 + 思源黑体，可商用），`assets/templates/classic/zh-standard.typ` 是方正原版（书宋/小标宋/兰亭中黑/黑体/楷体/仿宋，个人自用）；选版按工作流第 0 步；两版都需 Times New Roman；缺字体版式会偏，交付前用 `python scripts/typst_lint.py assets/templates/zh-standard.typ` 或 `.../classic/zh-standard.typ` 检查；依赖 `@preview/pointless-size:0.1.2`（字号用 `zh(n)` 映射，见 [03](references/03-中文排版.md) §2.7）。完整说明与参数表见 [10-范例库](references/10-范例库.md) §4。

## 官方与社区资料

- 官方文档：<https://typst.app/docs/>
- 官方教程：<https://typst.app/docs/tutorial/>
- 中文教程（小蓝书）：<https://typst.dev/tutorial/>
- 中文社区导航：<https://typst.dev/guide/>
- 中文文档：<https://typst.dev/docs/>
- Universe：<https://typst.app/universe>
- 源码与变更日志：<https://github.com/typst/typst>
- Awesome Typst：<https://github.com/qjcg/awesome-typst>

## 维护边界（改本仓库前先看）

- 仓库整体 MIT。`references/12-版式设计.md` 与杂志/瑞士模板的版式方法论参考 `guizang-ppt-skill`（AGPL-3.0），只取思想、方法、色值与版式编号，Typst 代码和中文表述为独立重写。
- **搬思想不用改许可，搬表达要改**：把它的 HTML/CSS/JS 翻译成 Typst、或大段引用其文档原文，受影响文件必须改为 AGPL-3.0 并保留版权声明；只是调数值、改配色、照思路写新骨架，则不用改。
- 模板只写字体名、不分发字体。不要提交 `.ttf/.otf`，也不要强推带方正字体的 PDF（`.gitignore` 已排除 `*.pdf`）。
- 完整判断表与改动步骤见 README「给后续维护者：什么情况下要改许可」，来源与字体授权见 `LICENSE`。
