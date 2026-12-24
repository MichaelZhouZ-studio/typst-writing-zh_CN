// ============================================================
// 思源版（默认/商用）：本目录为顶层思源字族模板，与 classic/ 方正版自用并存，勿互相覆盖；选版按 SKILL.md 工作流第 0 步。
// 字体策略：只用 Source Han Serif SC（宋体：正文/定理/引注）与 Source Han Sans（黑体：标题/标签/编号），本机真实字重齐全。
// 思源无楷体字族：引注/强调位用宋体 Regular + 强调色替代，不混 SimSun / KaiTi 等系统字体。
// assets/templates/classic/ 是个人自用版（方正字族）；本目录为可商用版。
// ============================================================
// 中文学习笔记/讲义模板 · Typst 0.15
// 体裁：读书笔记、课程讲义、复习笔记、知识卡片集
// 结构来源：定理/证明环境（cheny 类笔记包思想重写）、左色条笔记卡、
//   概念卡（术语+释义）、章扉页；全部代码独立实现，不复制任何包源码。
// 用法：复制本文件，改 THEME 与元数据，替换正文即可。
// 编译：typst compile zh-notebook.typ
// 依赖：无第三方包
// ============================================================

#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验

// ---------- 主题（一份文档只选一套，改 THEME 一处换肤） ----------
#let NOTE-THEMES = (
  "ink-teal": (name: "墨青", accent: rgb("#22645e"), paper: rgb("#fbfcfb"), panel: rgb("#eef4f2"), line: rgb("#d5e1dd"), muted: rgb("#6c787b")),
  "indigo":   (name: "靛蓝", accent: rgb("#45578b"), paper: rgb("#fcfcfd"), panel: rgb("#eef1f8"), line: rgb("#d8deec"), muted: rgb("#6c7183")),
  "kraft":    (name: "牛皮纸", accent: rgb("#9b5a2e"), paper: rgb("#faf5ec"), panel: rgb("#f3e9d8"), line: rgb("#e2d5bd"), muted: rgb("#7b7167")),
)
#let THEME = "ink-teal"
#let NT = NOTE-THEMES.at(THEME)
#let T = (
  paper: NT.paper, ink: rgb("#242f32"), accent: NT.accent,
  panel: NT.panel, line: NT.line, muted: NT.muted,
)

// ---------- 字族（思源版） ----------
#let S-SERIF = ("Source Han Serif SC",)
#let S-SANS = ("Source Han Sans",)
#let F-BODY = S-SERIF
#let F-HEAD = S-SANS
#let F-RAW = ("DejaVu Sans Mono", "Consolas", "Source Han Sans")

// 字位函数：组件内强调走字位，不走 weight:bold（见 03-中文排版 §2.5）
#let hei(body) = text(font: F-HEAD, weight: "medium", body)
#let song-strong(body) = text(font: F-HEAD, weight: "bold", body)

// ---------- 全局样式 ----------
#set document(title: "学习笔记模板", author: "姓名", description: "学习笔记模板", keywords: ("学习笔记", "Typst"))
#set page(
  paper: "a4",
  margin: (top: 23mm, bottom: 23mm, left: 25mm, right: 23mm),
  numbering: "1",
  header: context {
    let h = query(heading.where(level: 1).before(here()))
    if h.len() > 0 {
      set text(size: 8pt, fill: T.muted, font: F-HEAD)
      align(right, h.last().body)
      v(-2pt)
      line(length: 100%, stroke: 0.4pt + T.line)
    }
  },
)
#set text(lang: "zh", region: "CN", font: F-BODY, size: 10.5pt, fill: T.ink)
#set par(justify: true, leading: 0.8em, spacing: 0.9em,
  first-line-indent: (amount: 2em, all: true))
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
#show heading: set text(font: F-HEAD, fill: T.ink)
#show heading: set text(cjk-latin-spacing: none)
#show heading.where(level: 1): it => {
  if it.location().page() > 1 { pagebreak(weak: true) }
  it
}
#show heading.where(level: 1): set text(size: 17pt, weight: "bold")
#show heading.where(level: 2): set text(size: 13pt, weight: "bold")
#show heading.where(level: 3): set text(size: 11pt, weight: "medium")
#show raw: set text(font: F-RAW, size: 9pt)
#show figure.caption: set text(size: 9pt, fill: T.muted)
#show figure.caption: set par(first-line-indent: 0em)
#show link: set text(fill: T.accent)

// ---------- 章扉（章号大数字 + 章题 + 引导语） ----------
#let chapter-opener(num, title, intro) = block(width: 100%, above: 1.4em, below: 1.6em)[
  #grid(columns: (auto, 1fr), column-gutter: 16pt, align: horizon)[
    #text(font: F-HEAD, weight: "light", size: 44pt, fill: T.accent)[#num]
  ][
    #hei[第 #num 章]
    #v(0.2em)
    #text(font: F-HEAD, weight: "bold", size: 17pt)[#title]
    #v(0.5em)
    #line(length: 100%, stroke: 0.6pt + T.line)
    #v(0.4em)
    #text(size: 9.5pt, fill: T.muted)[#intro]
  ]
]

// ---------- 定理环境（计数器编号 + 标签可引用） ----------
#let theorem-counter = counter("theorem")
#let definition-counter = counter("definition")
#let example-counter = counter("example")

#let _env-block(counter, name, body, title: none, fill: T.panel, stroke-c: T.accent) = {
  counter.step()
  block(
    width: 100%, breakable: true,
    fill: fill,
    stroke: (left: 2.5pt + stroke-c, rest: none),
    inset: (left: 12pt, right: 12pt, top: 9pt, bottom: 9pt),
    above: 1.2em, below: 1.2em,
  )[
    #context {
      let n = counter.get().first()
      hei[#name #n]
      if title != none [　#hei(title)]
    }
    #v(0.35em)
    #body
  ]
}

#let theorem(title: none, body) = _env-block(theorem-counter, "定理", body, title: title)
#let lemma(title: none, body) = _env-block(theorem-counter, "引理", body, title: title)
#let definition(title: none, body) = _env-block(definition-counter, "定义", body, title: title)
#let example(title: none, body) = _env-block(example-counter, "例", body, title: title)

// 证明块：sticky 标题 + 证毕符（思想源自经典排印惯例，代码独立实现）
#let proof(body, title: "证明") = block(width: 100%, breakable: true, above: 0.6em, below: 1.2em)[
  #block(sticky: true, above: 0pt, below: 0.4em)[
    #text(font: F-HEAD, size: 9.5pt, fill: T.muted)[#title.]
  ]
  #body
  #h(1fr) #box(square(size: 4.5pt, stroke: 0.6pt + T.accent), baseline: 20%)
]

// ---------- 笔记卡（左色条 + 浅底，题目来源 discussion 的 note/callout 思想重写） ----------
#let note-card(title: none, body, accent: T.accent) = block(
  width: 100%, breakable: true,
  fill: accent.lighten(94%),
  stroke: (left: 2.5pt + accent, rest: none),
  inset: (left: 12pt, right: 12pt, top: 9pt, bottom: 9pt),
  above: 1.2em, below: 1.2em,
)[
  #if title != none [
    #hei(title)
    #v(0.35em)
  ]
  #body
]

// ---------- 概念卡（术语 + 释义，学习笔记专用） ----------
#let concept-list(..items) = block(
  width: 100%, fill: T.panel, inset: (x: 14pt, y: 10pt),
  above: 1.2em, below: 1.2em, radius: 0pt,
)[
  #grid(columns: (auto, 1fr), column-gutter: 12pt, row-gutter: 8pt, ..items)
]

// ---------- 提示框（标题黑体位 + 内容宋体，骨架同 12-版式设计 §6.11） ----------
#let tip-box(title, body) = note-card(title: title, body)

// ---------- 复习自测卡（问题 + 折叠式思考留白） ----------
#let review-card(questions) = block(
  width: 100%, fill: T.panel, inset: (x: 14pt, y: 12pt),
  above: 1.4em, below: 1.4em,
)[
  #hei[复习自测]
  #v(0.5em)
  #line(length: 100%, stroke: 0.4pt + T.line)
  #v(0.6em)
  #set par(first-line-indent: 0em, leading: 0.9em, spacing: 0.8em)
  #for (i, q) in questions.enumerate(start: 1) [
    #block(above: 0.5em, below: 0.5em)[
      #text(font: F-HEAD, size: 9.5pt, fill: T.accent)[Q#i]　#q
    ]
  ]
]

// ============================================================
// 以下为示例内容（自拟），使用时整段替换
// ============================================================

#chapter-opener(1, [线性代数的三条主线], [向量空间、线性映射与矩阵是同一件事的三种说法——笔记围绕这条主线组织，定理卡记结论，例卡记手感，概念卡记术语。])

= 向量空间

#definition(title: [向量空间])[
  设 $V$ 是一个非空集合，其上定义加法与数乘两种运算。若加法满足交换律与结合律、存在零向量与负向量、数乘满足分配律与结合律，则称 $V$ 为数域 $bb(F)$ 上的*向量空间*。
]

#note-card(title: [为什么定义这么抽象？])[
  抽象的意义在于一次证明、处处适用：平面上的箭头、多项式、声音信号，只要满足八条公理，后面推出的所有定理对它们同时成立。记公理不要背顺序，记"两种运算 + 八条约束"。
]

#theorem(title: [零向量唯一])[
  向量空间中的零向量唯一。
]
#proof[
  设 $0$ 与 $0'$ 都是零向量。由零向量的定义，$0 = 0 + 0' = 0'$。∎
]

== 线性无关

#definition(title: [线性无关])[
  向量组 $v_1, dots, v_n$ 线性无关，当且仅当 $sum_(i=1)^n c_i v_i = 0$ 时必有 $c_1 = dots = c_n = 0$。
]

#example(title: [判断两个向量是否线性无关])[
  $v_1 = (1, 2)$，$v_2 = (2, 4)$：$v_2 = 2 v_1$，故相关。
  $v_1 = (1, 2)$，$v_2 = (2, 3)$：无比例关系，故无关。
]

#note-card(title: [易错点], accent: rgb("#a6191f"))[
  "线性无关"考察的是*任意*一组不全为零的系数，不是某组特殊系数。判断时优先找比例关系，再用行列式。
]

= 线性映射

#chapter-opener(2, [矩阵即映射], [把矩阵看成"作用在向量上的动作"，乘法结合律、秩、行列式都会变得直观。])

#definition(title: [秩])[
  矩阵列向量的极大线性无关组所含向量个数，称为列秩；行秩恒等于列秩，统称秩 $"rank"(A)$。
]

#theorem(title: [秩—零化度定理])[
  对 $m times n$ 矩阵 $A$，$"rank"(A) + "dim"(N(A)) = n$。
]

#tip-box([这一章怎么复习])[
  每个定理先想一个二维反例或图示再记公式；映射观点优先于坐标计算。复习自测卡隔天再做一遍，全对才算过关。
]

#review-card((
  [叙述零向量唯一性的证明思路（两步，用到哪两条公理？）],
  [秩—零化度定理中 $n$ 指什么维度？给一个 $"rank"(A) = n$ 的例子],
  [线性无关的"任意不全为零"与"存在全为零"分别对应什么结论？],
))
