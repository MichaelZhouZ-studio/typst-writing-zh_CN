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
// 中文幻灯片模板 · Typst 0.15（不依赖第三方包）
// 编译：typst compile zh-slides.typ
// ============================================================

// 幻灯片属现代风：思源版只用思源黑体；拉丁字母由 Arial 接管，不挂 SimHei 等系统字体。
#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验
// 本机实测（typst.Fonts）：思源黑体族名只有 "Source Han Sans"，无 SC/CN 后缀变体。
// raw 代码块内含中文注释，等宽候选不含中文；第 3 项必须是真实存在的中文字体，
// 否则回退到系统隶书（LiSu）出现书法观感。
#let S-SANS = ("Source Han Sans",)
#let F-BODY = ((name: "Arial", covers: "latin-in-cjk"), ..S-SANS)
#let F-HEAD = F-BODY
#let F-RAW = ("DejaVu Sans Mono", "Consolas", "Source Han Sans") // 等宽优先，中文回退到真实思源黑体（避免 LiSu）


// 文档属性：导出 PDF 的属性栏；换标题/作者时改这里（个人文档 author 用偏好称呼，见 SKILL.md 工作流 0.5 步）
#set document(title: "幻灯片标题", author: "作者", description: "幻灯片模板", keywords: ("幻灯片", "Typst"))

#set page(
  paper: "presentation-16-9",
  margin: (x: 2cm, y: 1.5cm),
  fill: white,
  footer: context [
    #set text(size: 10pt, fill: luma(130))
    #align(right)[#counter(page).display() / #counter(page).final().first()]
  ],
)
#set text(
  lang: "zh",
  region: "CN",
  font: F-BODY,
  size: 20pt,
  fill: rgb("#1f2937"),
)
#set par(leading: 0.9em, spacing: 0.8em, first-line-indent: 0em)
#show raw: set text(font: F-RAW) // 行内 raw 与代码块不混进楷/仿宋/粗黑
#set heading(numbering: none)
#show heading: set text(font: F-HEAD)
#show heading: it => block(above: 0em, below: 0.9em)[
  #text(size: 30pt, weight: "medium", fill: rgb("#0f4c81"))[#it.body]
  #v(0.35em)
  #line(length: 100%, stroke: 2pt + rgb("#0f4c81"))
]
#show strong: set text(fill: rgb("#0f4c81"))
#show link: set text(fill: rgb("#0f4c81"))

#let accent = rgb("#0f4c81")
#let soft = rgb("#eef2f7")

#let slide(title: none, body) = {
  pagebreak()
  if title != none {
    heading(level: 1, outlined: false)[#title]
  }
  body
}

// ============================================================
// 封面
// ============================================================
#page(margin: (x: 2.4cm, y: 2cm), footer: none)[
  #v(2.2cm)
  #text(size: 42pt, weight: "medium", fill: accent)[中文幻灯片模板]
  #v(0.4em)
  #text(size: 22pt, fill: luma(90))[Typst 0.15 排版示例]
  #v(0.8em)
  #line(length: 40%, stroke: 3pt + accent)
  #v(3.2cm)
  #text(size: 17pt)[张三 · 某某研究院]
  #v(0.2em)
  #text(size: 14pt, fill: luma(110))[2026 年 12 月]
]

// ============================================================
// 大纲
// ============================================================
#slide(title: [本次分享])[
  #set text(size: 22pt)
  #set par(spacing: 1.2em)
  - 为什么用 Typst
  - 三分钟上手：标记、代码、公式
  - 中文排版的四个关键设置
  - 常见坑与排查方法
  - 下一步：模板与协作
]

// ============================================================
// 两栏：要点 + 代码
// ============================================================
#slide(title: [三分钟上手])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.2em,
    [
      #set text(size: 19pt)
      *标记模式*
      - `= 标题`
      - `*粗体*`、`_斜体_`
      - `- 列表`、`+ 有序`
      - `$x^2$` 行内公式

      #v(0.6em)
      *代码模式*
      - `#let` 定义变量
      - `#set` 改默认样式
      - `#show` 改渲染方式
    ],
    [
      #set text(size: 12pt)
      ```typst
      #set page(paper: "a4")
      #set text(lang: "zh",
        font: "Source Han Serif SC",
        size: 10.5pt)

      = 引言

      中文正文 $a^2 + b^2 = c^2$。
      ```
      #v(0.4em)
      #text(size: 14pt, fill: luma(100))[源码即成品：没有“导出”这一步。]
    ],
  )
]

// ============================================================
// 中文排版四件套
// ============================================================
#slide(title: [中文排版的四个关键设置])[
  #set text(size: 19pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.4em,
    row-gutter: 1em,
    block(fill: soft, inset: 12pt, radius: 4pt)[
      *语言与地区*\
      `lang: "zh", region: "CN"`\
      断行、标点、避头尾都靠它
    ],
    block(fill: soft, inset: 12pt, radius: 4pt)[
      *字体组合*\
      西文 Times + 中文宋体\
      首项加 `covers: "latin-in-cjk"`
    ],
    block(fill: soft, inset: 12pt, radius: 4pt)[
      *首行缩进*\
      `first-line-indent: (amount: 2em, all: true)`\
      首段也要缩进
    ],
    block(fill: soft, inset: 12pt, radius: 4pt)[
      *行距*\
      `leading: 0.8em`\
      约等于 1.8 倍行距
    ],
  )
]

// ============================================================
// 表格
// ============================================================
#slide(title: [效果对比])[
  #set text(size: 16pt)
  #align(center)[
    #table(
      columns: (auto, auto, auto),
      align: (left, center, center),
      stroke: none,
      inset: (x: 14pt, y: 8pt),
      table.hline(stroke: 1.2pt),
      table.header([方案], [返工率], [耗时]),
      table.hline(stroke: 0.6pt),
      [手工排版], [23%], [42 min],
      [模板系统], [11%], [12 min],
      [本文方法], [6%], [7 min],
      table.hline(stroke: 1.2pt),
    )
  ]
  #v(0.8em)
  #text(size: 14pt, fill: luma(100))[注：数据来自 120 份中文文档的统计。]
]

// ============================================================
// 公式
// ============================================================
#slide(title: [公式与编号])[
  #set text(size: 20pt)
  行内公式 $E = m c^2$ 可以直接写在句子里。

  #v(0.6em)
  #align(center)[
    $ integral_0^1 x^2 dif x = 1/3 $
  ]
  #v(0.4em)
  #text(size: 16pt, fill: luma(100))[变量斜体、单位正体、编号交给计数器。]
]

// ============================================================
// 结尾
// ============================================================
#slide(title: [下一步])[
  #set text(size: 22pt)
  - 把常用版式封装成 `template.typ`
  - 章节拆分为 `chapters/*.typ`
  - 用 `typst watch` 边写边看
  - 交付时锁定包版本与字体

  #v(1.2em)
  #text(size: 26pt, weight: "medium", fill: accent)[谢谢！]
]
