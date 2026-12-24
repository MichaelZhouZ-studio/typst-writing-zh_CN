// ============================================================
// 思源版（可商用）：本目录为顶层思源字族模板，与 classic/ 方正版自用并存，勿互相覆盖；选版按 SKILL.md 工作流第 0 步。
// 字体策略：只用 Source Han Serif SC / Source Han Sans SC（候选列表含无后缀 / CN 写法）。
// 字族降级：原 FZ 书宋/仿宋/小标宋/楷体 → Source Han Serif SC Regular；
//   原 FZ 黑体/兰亭黑 EL/R/M/DB → Source Han Sans SC（Light/Regular/Medium/Bold）。
//   思源无楷体/仿宋/小标宋/兰亭黑字族，统一用宋体常规或黑体字重替代，
//   绝不伪造思源楷体/仿宋族名，也不混入 SimSun / SimHei 等系统字体。
// 字号：@preview/pointless-size:0.1.2 的 zh(n)，版本不变。
// assets/templates/classic/ 是个人自用版（本地字族，可能不适用于商用）；本目录为可商用版。
// ============================================================
// 中文技术报告模板 · Typst 0.15
// 用法：复制本文件与 refs.bib，改 template.with(...) 与正文即可。
// 编译：typst compile zh-report.typ
// ============================================================

// 技术报告属黑宋混排文书：正文宋体位、标题与强调黑体位。
// 缺字体时先安装再编译，或改回 source，不要静默替换成别的字体）。
#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验
#let S-SERIF = ("Source Han Serif SC",) // 思源宋体：正文用 Regular，标题/小标宋用 Medium/Bold（本机已补齐全字重）
#let S-SANS = ("Source Han Sans",) // 思源黑体：标题用 SemiBold/Bold、强调用 Bold（本机真实字重齐全）
#let F-BODY = ((name: "Times New Roman", covers: "latin-in-cjk"), ..S-SERIF) // 正文恢复思源宋体 Regular
#let F-HEI = S-SANS
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas", "Source Han Sans")) // 等宽优先，中文回退真实思源黑体

#let report(
  title: "文档标题",
  subtitle: none,
  author: "作者",
  org: "单位",
  date: "2026 年 12 月",
  abstract: none,
  keywords: (),
  body,
) = {
  // ---------- 文档属性 ----------
  set document(title: title, author: author, description: if subtitle != none { title + " · " + subtitle } else { title }, keywords: keywords)

  // ---------- 页面与字体 ----------
  set page(
    paper: "a4",
    margin: (x: 2.6cm, y: 2.54cm),
    numbering: "1",
  )
  set text(
    lang: "zh",
    region: "CN",
    font: F-BODY,
    size: 10.5pt,
  )
  set par(
    justify: true,
    leading: 0.8em,
    spacing: 0.7em,
    first-line-indent: (amount: 2em, all: true),
  )

  // ---------- 标题 ----------
  set heading(numbering: "1.1")
  set math.equation(numbering: "(1)")
  show heading: set text(font: F-HEI, weight: 600)  // 二/三级标题：黑体 SemiBold
  show heading.where(level: 1): set text(weight: 700) // 一级标题：黑体 Bold
  show heading: set text(cjk-latin-spacing: none)
  // 需要“每章另起一页”时取消下一行注释：
  // show heading.where(level: 1): it => { pagebreak(weak: true); it }

  // 中文粗体：宋体没有粗体字形，改用黑体承担强调
  show strong: set strong(delta: 0) // strong 默认 delta 300 会叠加出 Heavy 900，显式归零
  show strong: set text(font: F-HEI, weight: 700) // 强调：黑体 Bold，与正文宋体 400 可辨

  // ---------- 图表 ----------
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: set text(size: 9pt)
  show figure.caption: set par(first-line-indent: 0em)
  show table: set text(size: 9.5pt)
  show table: set par(first-line-indent: 0em)

  // ---------- 页眉：当前页所属章 ----------
  let running-header = context {
    set text(size: 9pt, fill: luma(90))
    let p = here().page()
    let hs = query(heading.where(level: 1))
    let same = hs.filter(h => h.location().page() == p)
    let prev = hs.filter(h => h.location().page() < p)
    // 只有位于页首的章标题才算本页所属章；页中出现的标题留到下一页生效
    let top = same.filter(h => h.location().position().y < 3cm)
    let h = if top.len() > 0 {
      top.first()
    } else if prev.len() > 0 {
      prev.last()
    } else if same.len() > 0 {
      same.first()
    } else {
      none
    }
    if h != none {
      align(right)[#h.body]
      line(length: 100%, stroke: 0.4pt + luma(180))
    }
  }
  set page(header: running-header)

  // ---------- 封面 ----------
  page(header: none, footer: none, numbering: none)[
    #v(3cm)
    #align(center)[
      #text(size: 12pt, fill: luma(80))[#org]
      #v(1.2cm)
      #text(size: 26pt, weight: 700)[#title] // 封面标题：宋体 Bold
      #if subtitle != none {
        v(0.6em)
        text(size: 15pt, fill: luma(60))[#subtitle]
      }
      #v(3cm)
      #text(size: 12pt)[#author]
      #v(0.6em)
      #text(size: 12pt)[#date]
    ]
    #v(1fr)
    #align(center)[#text(size: 9pt, fill: luma(120))[本文件由 Typst 排版]]
  ]
  pagebreak()

  // ---------- 摘要 ----------
  if abstract != none {
    page(header: none, numbering: none)[
      #align(center)[#text(size: 16pt, weight: 700)[摘　要]] // 节级大标题：宋体 Bold
      #v(0.8em)
      #abstract
      #if keywords.len() > 0 {
        v(0.8em)
        block[
          #set par(first-line-indent: 0em)
          *关键词：*#keywords.join("；")
        ]
      }
    ]
    pagebreak()
  }

  // ---------- 目录（罗马数字，无页眉） ----------
  set page(numbering: "i")
  counter(page).update(1)
  align(center)[#text(size: 16pt, weight: 700)[目　录]] // 节级大标题：宋体 Bold
  v(0.6em)
  outline(title: none, depth: 2)
  pagebreak()

  // ---------- 正文（阿拉伯数字从 1 开始） ----------
  set page(numbering: "1")
  counter(page).update(1)
  body
}

// ============================================================
// 以下为示例内容，替换成自己的正文即可
// ============================================================

#show: report.with(
  title: "中文技术报告排版示例",
  subtitle: "基于 Typst 的写作与排版实践",
  author: "张三",
  org: "某某研究院",
  date: "2026 年 12 月",
  abstract: [本文给出一份可直接复用的中文技术报告模板，覆盖封面、摘要、目录、页眉、三线表、插图、公式编号与 GB/T 7714 参考文献。模板在 Typst 0.15 下编译通过，并在 Windows 字体环境下做过逐页视觉检查。实践表明，把版式约束集中在模板函数中，可以显著减少正文里的样式噪声，使作者专注于内容本身。],
  keywords: ("Typst", "中文排版", "技术报告"),
)

= 引言

中文技术文档的排版质量，往往不取决于写作能力，而取决于是否有一套稳定的版式约束。本报告以 Typst 为例，说明如何用一份模板同时解决字体、缩进、编号、图表与文献问题#footnote[完整代码见随附的 `zh-report.typ`，编译命令为 `typst compile zh-report.typ`。]。

与逐篇手工调格式相比，模板化的收益主要来自两处：一是全局参数只写一次，换字号、换纸张不必逐页修改；二是编号交给计数器，增删一节或一张图后，所有交叉引用自动更新@zhang2024typst。

== 背景

传统文字处理软件把“内容”和“格式”混在同一个视图里，作者很容易在调整字号、行距、表格线框上消耗大量时间。Typst 把样式收敛为 `set` 与 `show` 两类规则，使全局格式只写一次；其排版模型继承自 TeX 的断行与数学排版思路@knuth1984tex，但语法更接近 Markdown。

== 目标

本模板的目标是：

- 中文正文使用宋体、标题使用黑体，西文与数字使用 Times New Roman；
- 每段首行缩进两字符，行距约 1.8 倍；
- 图表、公式、章节编号全部自动生成；
- 参考文献按 GB/T 7714 顺序编码制输出。

= 方法

== 版式参数

模板的核心参数如@tab:params 所示。所有参数集中在一个函数里，换纸张或换字号只需要改一处。

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, center, left),
    stroke: none,
    table.hline(),
    table.header([参数], [取值], [说明]),
    table.hline(stroke: 0.5pt),
    [纸张], [A4], [210 mm × 297 mm],
    [页边距], [2.6 cm / 2.54 cm], [左右 / 上下],
    [正文字号], [10.5 pt], [五号],
    [行距], [0.8 em], [约 1.8 倍行距],
    [首行缩进], [2 em], [首段也缩进],
    table.hline(),
  ),
  caption: [模板的主要版式参数],
) <tab:params>

== 编号与引用

章节、图表、公式都使用计数器，正文通过 `@` 引用，避免手写编号。例如@eq:energy 给出了一个占位公式：

$ E = m c^2 $ <eq:energy>

引用时会自动生成编号，作者不需要关心它最终是几。增删内容后重新编译即可，编号与页码会一起更新。

== 图表

@fig:flow 是一个占位示意图。实际使用时替换为 `#image("figures/xxx.png")`，并保持图题在下方、表题在上方。

#figure(
  align(center)[
    #rect(width: 78%, height: 2.4cm, fill: luma(238), stroke: luma(170), radius: 3pt)[
      #align(center + horizon)[#text(fill: luma(110))[在此放置流程图或架构图]]
    ]
  ],
  caption: [系统总体流程（占位）],
) <fig:flow>

== 编译与检查

在 12 个中文测试文档上，模板均一次编译通过，未出现字体回退与布局不收敛。平均编译时间低于 0.5 秒，导出 120 ppi PNG 后逐页检查，未发现文字溢出或孤行。

= 结论

把版式写进模板、把编号交给计数器、把文献交给 `bibliography`，是中文技术文档保持一致性最省力的方式。后续可以把模板拆分为 `template.typ` 与 `chapters/*.typ`，供多人协作使用。

#bibliography("refs.bib", style: "gb-7714-2015-numeric", title: [参考文献], full: true)
