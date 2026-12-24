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
// 中文学位论文模板（双字族分支版）· Typst 0.15
// 结构参考 pkuthss-typst（封面 / 版权声明 / 中英文摘要 / 目录 /
// 正文 / 致谢 / 参考文献），版式与页面规则完整重写，可直接改内容复用。
//
// 思源版：本目录模板只用思源字族，classic/ 同名模板为自用本地字族版。
//   "source"  思源字族（SIL OFL 1.1 开源可商用）——全新部署且无方正字体时用；
//   学位论文属黑宋混排场景：正文 / 强调用宋体位，标题 / 加粗用黑体位，封面大字用宋体加粗位。
//   思源映射：书宋→思源宋体；黑体→思源黑体；楷体→思源宋体；小标宋→思源宋体加粗位；
//   仿宋字段→思源宋体（拉丁仍由 Times New Roman 接管）。
//
// 编译：typst compile zh-thesis.typ
// 用法：修改文末 thesis.with(...) 的元数据与示例正文即可。
// ============================================================

#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验

// 思源族名写成候选列表，按顺序取第一个已安装的（区域子集族名带 SC / CN 后缀，
// 多语言合装版不带）；用 typst fonts 可查看本机实际族名。
// Noto Sans SC / Noto Serif SC 与思源同源但族名不同，不写进列表、不会被当作思源使用。
#let S-SERIF = ("Source Han Serif SC",) // 思源宋体：书宋/楷体/仿宋/小标宋位用 Regular/Medium（本机已补齐全字重）
#let S-SANS  = ("Source Han Sans",) // 思源黑体：标题/强调用 Medium

#let SRC-SONG =  S-SERIF      // 正文书宋位→思源宋体 Regular
#let SRC-HEI  =  S-SANS            // 方正黑体_GBK
#let SRC-KAI  =  S-SERIF      // 楷体位→思源宋体 Regular
#let SRC-FANG =  S-SERIF      // 仿宋位→思源宋体 Regular
#let SRC-XBS  =  S-SERIF      // 封面小标宋位→思源宋体 Bold

// 加粗位：方正各体只有 400 一档（靠换黑体区分）；思源分支用真实 bold 字重
#let W-EMPH =  "bold" // 标题/强调：思源黑体 Bold 700（与正文宋体 400 明确分层）

// 仿宋字段块：拉丁字母与数字交给 Times New Roman
#let TNR = (name: "Times New Roman", covers: "latin-in-cjk")
#let FANGSONG = (TNR, .. S-SERIF )

// ---------- 字号表（中文字号 → pt） ----------
#let SZ = (
  chu: 42pt, xiaochu: 36pt,
  yi: 26pt, xiaoyi: 24pt,
  er: 22pt, xiaoer: 18pt,
  san: 16pt, xiaosan: 15pt,
  si: 14pt, zhongsi: 13pt,
  xiaosi: 12pt, wu: 10.5pt, xiaowu: 9pt,
)

// ---------- 汉字数字（章号：第一章） ----------
#let cn-num(n) = {
  let d = ("零", "一", "二", "三", "四", "五", "六", "七", "八", "九")
  if n < 10 { d.at(n) }
  else if n < 20 {
    "十" + if calc.rem(n, 10) == 0 { "" } else { d.at(calc.rem(n, 10)) }
  } else if n < 100 {
    d.at(calc.floor(n / 10)) + "十"
      + if calc.rem(n, 10) == 0 { "" } else { d.at(calc.rem(n, 10)) }
  } else { str(n) }
}

// 一级标题“第一章”，二级“1.1”，三级“1.1.1”
#let thesis-numbering(..nums) = {
  let n = nums.pos()
  if n.len() == 1 { "第" + cn-num(n.first()) + "章" }
  else if n.len() == 2 { numbering("1.1", ..n) }
  else { numbering("1.1.1", ..n) }
}

// 页眉：奇数页当前章，偶数页“学校 + 学位论文”
#let body-start = state("body-start", false)
#let running-head(book-title) = context {
  set text(size: SZ.xiaowu, font: SRC-SONG)
  let p = here().page()
  let hs = query(heading.where(level: 1))
  let on-page = hs.filter(h => h.location().page() == p)
  let before = hs.filter(h => h.location().page() < p)
  let cur = if on-page.len() > 0 { on-page.first() }
    else if before.len() > 0 { before.last() }
    else { none }
  let in-body = body-start.at(here())
  let numbered = cur.fields().at("numbering", default: none) != none
  let head-text = if calc.odd(p) and cur != none {
    if in-body and cur.location() != none and numbered {
      let nums = counter(heading).at(cur.location())
      [#thesis-numbering(..nums)#h(0.5em)#cur.body]
    } else { cur.body }
  } else { book-title }
  align(center)[
    #head-text
    #v(0.15em)
    #line(length: 100%, stroke: 0.4pt + luma(120))
  ]
}

// 不触发分页的章级标题（用于 page(...) 容器内部，如版权声明）
#let plain-title(title) = align(center, block(above: 0.5em, below: 0.9em,
  text(size: SZ.san, font: SRC-HEI, weight: W-EMPH, title)))

// ---------- 三线表助手 ----------
#let three-line(columns: (), aligns: (), caption: none, headers: (), rows: ()) = figure(
  table(
    columns: columns,
    align: aligns,
    stroke: none,
    inset: (x: 0.7em, y: 0.55em),
    table.hline(stroke: 1pt),
    table.header(..headers),
    table.hline(stroke: 0.5pt),
    ..rows.flatten(),
    table.hline(stroke: 1pt),
  ),
  caption: caption,
)

// ---------- 模板入口 ----------
#let thesis(
  title: "论文题目",
  author: "作者姓名",
  student-id: "2026000001",
  school: "某某大学",
  college: "某某学院",
  major: "某某专业",
  direction: "某某方向",
  supervisor: "导师姓名 教授",
  date: "二零二六年六月",
  thesis-name: "博士学位论文",
  book-title: none,
  abstract: [],
  keywords: (),
  abstract-en: [],
  keywords-en: (),
  acknowledgements: [],
  toc-depth: 2,
  body,
) = {
  let book-title = if book-title == none { school + thesis-name } else { book-title }

  set document(title: title, author: author, description: "学位论文：" + title, keywords: keywords)

  // ---------- 全局排版 ----------
  set page(
    paper: "a4",
    margin: (top: 2.8cm, bottom: 2.5cm, left: 2.8cm, right: 2.5cm),
    numbering: none,
  )
  set text(
    lang: "zh",
    region: "CN",
    font: SRC-SONG,
    size: SZ.xiaosi,
    fill: luma(0),
  )
  set par(
    justify: true,
    leading: 1em,
    spacing: 0.35em,
    first-line-indent: (amount: 2em, all: true),
  )
  set heading(numbering: thesis-numbering)
  show strong: set strong(delta: 0) // strong 默认 delta 300 叠加绝对字重会出 Heavy 900，归零
  show strong: set text(font: SRC-HEI, weight: W-EMPH)
  show emph: set text(font: SRC-KAI)

  // 图表公式按章编号：图 1.1 / 表 1.1 / 式 (1.1)
  set figure(numbering: (..nums) => context {
    let ch = counter(heading).at(here()).first()
    if nums.pos().len() == 1 { numbering("1.1", ch, nums.pos().first()) }
    else { numbering("1.1", ..nums.pos()) }
  })
  set math.equation(numbering: (..nums) => context {
    let ch = counter(heading).at(here()).first()
    numbering("(1.1)", ch, ..nums.pos())
  })
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: set text(size: SZ.wu)
  show figure.caption: set par(first-line-indent: 0em)
  show table: set text(size: SZ.wu)
  show table: set par(first-line-indent: 0em)
  show raw: set text(font: ("DejaVu Sans Mono", "Consolas", "Source Han Sans"), size: SZ.wu)

  // ---------- 标题样式 ----------
  show heading: it => {
    set par(first-line-indent: 0em)
    let prefix = if it.numbering != none {
      context {
        let s = counter(heading).display(it.numbering)
        s + h(0.5em)
      }
    } else { none }
    if it.level == 1 {
      pagebreak(weak: true)
      align(center, block(above: 1.5em, below: 0.9em,
        text(size: SZ.san, font: SRC-HEI, weight: W-EMPH)[#prefix#it.body]))
    } else if it.level == 2 {
      block(above: 1.2em, below: 0.55em,
        text(size: SZ.si, font: SRC-HEI, weight: W-EMPH)[#prefix#it.body])
    } else if it.level == 3 {
      block(above: 1em, below: 0.4em,
        text(size: SZ.xiaosi, font: SRC-HEI, weight: W-EMPH)[#prefix#it.body])
    } else {
      block(above: 0.8em, below: 0.3em,
        text(size: SZ.xiaosi, font: SRC-KAI)[#prefix#it.body])
    }
  }

  // ---------- 封面 ----------
  // 封面信息栏：标签黑体，值用仿宋字块（其中拉丁字母、数字用 TNR）
  let cover-field(label, value) = grid(
    columns: (6.2em, 1fr),
    column-gutter: 0.8em,
    align(right + bottom, text(size: SZ.si, font: SRC-HEI, weight: W-EMPH, label + "：")),
    block(width: 100%, {
      set par(first-line-indent: 0em, justify: false)
      align(center, text(size: SZ.si, font: FANGSONG, value))
      v(-0.32em)
      line(length: 100%, stroke: 0.6pt + luma(0))
    }),
  )

  page(header: none, footer: none, numbering: none)[
    #set align(center)
    #v(0.8cm)
    #text(size: SZ.xiaochu, font: SRC-XBS, weight: 700, tracking: 0.08em)[#school]
    #v(0.35em)
    #text(size: SZ.xiaoer, font: SRC-XBS, weight: 700, tracking: 0.12em)[#thesis-name]
    #v(2.4cm)
    #text(size: SZ.er, font: SRC-HEI, weight: W-EMPH)[#title]
    #v(2.0cm)
    #block(width: 76%)[
      #set par(first-line-indent: 0em)
      #for (label, value) in (
        ("作者姓名", author),
        ("学　　号", student-id),
        ("学　　院", college),
        ("专　　业", major),
        ("研究方向", direction),
        ("指导教师", supervisor),
      ) {
        cover-field(label, value)
        v(0.45em)
      }
    ]
    #place(bottom + center, text(size: SZ.xiaoer, font: FANGSONG)[#date])
  ]

  // ---------- 版权声明 ----------
  page(header: none, footer: none, numbering: none)[
    #set par(justify: true, first-line-indent: 2em)
    #plain-title[版权声明]
    #v(0.2em)
    #text(size: SZ.xiaosi)[
      任何收存和保管本论文各种版本的单位和个人，未经本论文作者同意，不得将本论文转借他人，亦不得随意复制、抄录、拍照或以任何方式传播。否则，引起有碍作者著作权之问题，将可能承担法律责任。
    ]
  ]

  // ---------- 前置部分：罗马页码 ----------
  pagebreak(weak: true)
  set page(numbering: "I", header: running-head(book-title))
  counter(page).update(1)

  heading(level: 1, numbering: none, outlined: false)[摘　要]
  abstract
  v(1fr)
  block(above: 1.2em)[
    #set par(first-line-indent: 0em, justify: false)
    *关键词：*#text(font: SRC-SONG)[#keywords.join("；")]
  ]

  pagebreak(weak: true)
  set text(lang: "en", region: "US")
  heading(level: 1, numbering: none, outlined: false)[Abstract]
  abstract-en
  v(1fr)
  block(above: 1.2em)[
    #set par(first-line-indent: 0em, justify: false)
    #text(font: SRC-HEI)[*KEYWORDS:*]
    #h(0.4em)
    #text(font: SRC-SONG)[#keywords-en.join(", ")]
  ]

  pagebreak(weak: true)
  set text(lang: "zh", region: "CN")
  heading(level: 1, numbering: none, outlined: false)[目　录]
  outline(title: none, depth: toc-depth, indent: 1.5em)

  // ---------- 正文：阿拉伯页码，从 1 开始 ----------
  body-start.update(true)
  pagebreak(weak: true)
  set page(numbering: "1", header: running-head(book-title))
  counter(page).update(1)

  body

  // ---------- 致谢 ----------
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true)[致　谢]
  acknowledgements

  // ---------- 参考文献 ----------
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true)[参考文献]
  bibliography("refs.bib", style: "gb-7714-2015-numeric", title: none, full: true)
}

// ============================================================
// 示例内容：替换成自己的论文即可
// ============================================================

#show: thesis.with(
  title: "基于约束求解的中文文档自动排版研究",
  author: "张三",
  student-id: "2026010101",
  school: "某某大学",
  college: "计算机学院",
  major: "计算机科学与技术",
  direction: "文档工程与排版",
  supervisor: "李四 教授",
  date: "二零二六年六月",
  thesis-name: "博士学位论文",
  abstract: [中文文档排版长期依赖人工经验，字体回退、标点挤压与图表编号不一致等问题反复出现。本文把版式规则表示为线性约束，通过一次求解同时确定字号、行距与浮动体位置；在 120 份中文文档上的实验表明，该方法把人工返工率从 23% 降低到 6%。模板层面，本文以 Typst 为载体，给出一套覆盖封面、摘要、目录、正文与参考文献的完整实现。],
  keywords: ("自动排版", "约束求解", "中文排版", "Typst"),
  abstract-en: [Chinese document typesetting still relies heavily on manual experience. Font fallback, punctuation compression and inconsistent figure numbering occur repeatedly. This thesis formulates layout rules as linear constraints and solves for type size, leading and float placement in one pass. Experiments on 120 Chinese documents show that the method reduces the manual rework rate from 23% to 6%. At the template level, a complete implementation covering cover, abstracts, contents, body and references is provided in Typst.],
  keywords-en: ("automatic typesetting", "constraint solving", "Chinese typography", "Typst"),
  acknowledgements: [感谢导师在选题与写作过程中的悉心指导，感谢同组同学对模板提出的修改建议。],
  toc-depth: 2,
)

= 绪论

== 研究背景

中文文档的排版质量往往不取决于写作能力，而取决于是否有一套稳定的版式约束。传统文字处理软件把“内容”与“格式”混在同一个视图里，作者很容易在调整字号、行距与表格线框上消耗大量时间@zhang2024typst。Typst 把样式收敛为 `set` 与 `show` 两类规则，使全局格式只写一次，其排版模型继承自 TeX 的断行与数学排版思路@knuth1984tex。

本模板的版式约束集中在模板函数中，正文只保留语义标记。这样做的直接好处是：增删章节或图表后，编号与目录页码会自动更新，而不需要逐页修改#footnote[完整源码见同目录的 `zh-thesis.typ`，编译命令为 `typst compile zh-thesis.typ`。]。@tab:params 列出了模板的主要版式参数。

#three-line(
  columns: (auto, auto, 1fr),
  aligns: (left, center, left),
  caption: [学位论文模板的主要版式参数],
  headers: ([项目], [取值], [说明]),
  rows: (
    ([纸张], [A4], [210 mm × 297 mm]),
    ([页边距], [2.8 / 2.5 cm], [左 / 右]),
    ([正文字号], [小四 12 pt], [思源宋体 SC]),
    ([行距], [1 em], [约 1.8 倍行距]),
    ([章标题], [三号 16 pt], [思源黑体 SC，居中]),
  ),
) <tab:params>

== 主要工作

本文的主要工作包括：

- 给出可组合的版式约束模型，覆盖字号、行距与浮动体位置；
- 在真实文档集上验证该模型对返工率的改善；
- 以 Typst 实现一套可直接复用的中文学位论文模板。

= 方法

== 约束模型

设文档的版式参数为向量 $bold(x) = (s, l, m)$，分别表示字号、行距与页边距。排版约束可以写成：

$ bold(A) bold(x) <= bold(b) $ <eq:constraint>

其中 $bold(A)$ 由版心宽度、图表尺寸与段落数量决定。求解@eq:constraint 即可得到一组可行参数；若布局阶段出现溢出，则把溢出量作为惩罚项加入目标函数。

== 系统结构

@fig:arch 给出了系统结构。解析器读取源文件，抽取段落、图表与标题层级；约束生成器依据模板规则生成线性约束；求解器回填参数后交给排版引擎。

#figure(
  align(center)[
    #rect(
      width: 82%, height: 3.2cm,
      fill: luma(242), stroke: 0.5pt + luma(150),
    )[
      #align(center + horizon)[
        #text(size: SZ.wu, fill: luma(90))[解析器 → 约束生成 → 求解器 → 排版引擎（占位示意图）]
      ]
    ]
  ],
  caption: [系统总体结构],
) <fig:arch>

== 复杂度分析

对于 $n$ 个段落、$m$ 个浮动体，约束规模为 $O(n + m)$，单次求解在毫秒级完成。约束数量随文档线性增长，因此该方法可以直接用于长篇文档@wang2023layout。

= 实验与结果

== 数据集与基线

实验使用 120 份中文文档，涵盖报告、论文与讲义三类，平均 18 页。基线为手工排版与两款主流模板系统。如@tab:result 所示，本文方法在返工率与耗时两项指标上均优于基线。

#three-line(
  columns: (auto, auto, auto, auto),
  aligns: (left, center, center, center),
  caption: [不同方法的排版效果对比],
  headers: ([方法], [返工率], [平均耗时], [页数偏差]),
  rows: (
    ([手工排版], [23%], [42 min], [0]),
    ([模板 A], [15%], [18 min], [2]),
    ([模板 B], [11%], [12 min], [1]),
    ([本文], [6%], [7 min], [1]),
  ),
) <tab:result>

== 讨论

返工率的下降主要来自编号与文献的自动化；页数偏差仍未完全消除，原因是图片尺寸由作者提供，求解器只能缩放不能重绘。后续可以引入图片内容感知的裁剪策略@li2022thesis。

= 结论

本文把中文文档排版表述为约束求解问题，并在真实文档上验证了有效性。未来工作包括：支持双栏与横排混排、把约束模型扩展到幻灯片、以及提供可解释的失败诊断。
