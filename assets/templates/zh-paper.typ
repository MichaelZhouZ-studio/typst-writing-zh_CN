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
// 中文学术论文模板 · Typst 0.15
// 编译：typst compile zh-paper.typ
// ============================================================

// 学术论文属黑宋混排场景：正文宋体位、标题与强调黑体位。
// 缺字体时先安装再编译，或改回 source，不要静默替换成别的字体）。
#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验
#let S-SERIF = ("Source Han Serif SC",) // 思源宋体：正文用 Regular，标题/小标宋用 Medium/Bold（本机已补齐全字重）
#let S-SANS = ("Source Han Sans",) // 思源黑体：标题用 SemiBold/Bold、强调用 Bold（本机真实字重齐全）
#let F-BODY = ((name: "Times New Roman", covers: "latin-in-cjk"), ..S-SERIF) // 正文恢复思源宋体 Regular
#let F-HEI = S-SANS
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas", "Source Han Sans")) // 等宽优先，中文回退真实思源黑体

#let paper(
  title: "论文题目",
  authors: ("作者一", "作者二"),
  affiliations: ("某某大学 计算机学院",),
  abstract: [],
  keywords: (),
  body,
) = {
  set document(title: title, author: authors.join("、"), description: "学术论文：" + title, keywords: keywords)

  set page(
    paper: "a4",
    margin: (top: 2.54cm, bottom: 2.54cm, inside: 2.8cm, outside: 2.4cm),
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
    spacing: 0.6em,
    first-line-indent: (amount: 2em, all: true),
  )

  set heading(numbering: "1.1")
  set math.equation(numbering: "(1)")
  show heading: set text(font: F-HEI, weight: 600)  // 二/三级标题：黑体 SemiBold
  show heading.where(level: 1): set text(weight: 700) // 一级标题：黑体 Bold
  show heading: set text(cjk-latin-spacing: none)
  show heading.where(level: 1): set text(size: 13pt)
  show heading.where(level: 2): set text(size: 11.5pt)
  show heading.where(level: 3): set text(size: 10.5pt)

  show strong: set strong(delta: 0) // strong 默认 delta 300 会叠加出 Heavy 900，显式归零
  show strong: set text(font: F-HEI, weight: 700) // 强调：黑体 Bold，与正文宋体 400 可辨

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: set text(size: 9pt)
  show figure.caption: set par(first-line-indent: 0em)
  show table: set text(size: 9.5pt)
  show table: set par(first-line-indent: 0em)

  // ---------- 标题区 ----------
  align(center)[
    #text(size: 18pt, weight: 700)[#title] // 封面文件标题：宋体 Bold
  ]
  v(0.8em)
  align(center)[
    #text(size: 12pt)[#authors.join("，")]
  ]
  v(0.3em)
  align(center)[
    #text(size: 9pt, fill: luma(70))[#affiliations.join("；")]
  ]
  v(1em)

  // ---------- 摘要 ----------
  block(
    width: 100%,
    inset: (x: 0%, y: 0.6em),
    stroke: (top: 0.5pt + luma(160), bottom: 0.5pt + luma(160)),
  )[
    #set par(first-line-indent: 0em, leading: 0.6em)
    #text(size: 9.5pt)[
      *摘　要：*#abstract
      #if keywords.len() > 0 [
        #parbreak()
        *关键词：*#keywords.join("；")
      ]
    ]
  ]
  v(0.6em)

  body
}

// ---------- 定理环境（轻量版） ----------
#let thm-counter = counter("theorem")
#let theorem(title: "定理", body) = block(
  breakable: false,
  above: 1em,
  below: 1em,
)[
  #thm-counter.step()
  #set par(first-line-indent: 0em)
  #text(weight: 700)[定理 #context thm-counter.display()：] #body // 定理标签：强调 Bold
]

#let proof(body) = block(
  breakable: false,
  above: 0.6em,
  below: 1em,
)[
  #set par(first-line-indent: 0em)
  _证明：_ #body #h(1fr) $square$
]

// ============================================================
// 示例内容
// ============================================================

#show: paper.with(
  title: "基于约束求解的中文文档自动排版方法",
  authors: ("张三", "李四"),
  affiliations: ("某某大学 计算机学院，北京 100000",),
  abstract: [针对中文文档中字体回退、标点挤压与图表编号不一致的问题，本文提出一种基于约束求解的排版方法。该方法把版式规则表示为线性约束，通过一次求解同时确定字号、行距与浮动体位置。在 120 份中文文档上的实验表明，本文方法把人工返工率从 23% 降低到 6%，平均排版时间缩短 41%。],
  keywords: ("自动排版", "约束求解", "中文排版", "Typst"),
)

= 引言

中文文档排版长期依赖人工经验：字体要选对，标点要全角，图表编号要连续，参考文献要符合 GB/T 7714。任何一项出错，读者第一眼就能看出来。现有模板系统多为“参数填空”式，遇到跨页表格、按章编号等组合需求时仍需手写大量规则。

本文把排版规则抽象为约束，尝试用一次求解代替反复试错。主要贡献有两点：其一，给出可组合的版式约束模型；其二，在真实文档集上验证了该模型对返工率的改善。

= 方法

== 约束模型

设文档的版式参数为向量 $bold(x) = (s, l, m)$，分别表示字号、行距与页边距。排版约束可以写成：

$ bold(A) bold(x) <= bold(b) $ <eq:constraint>

其中 $bold(A)$ 由版心宽度、图表尺寸与段落数量决定。求解@eq:constraint 即可得到一组可行参数。

== 求解流程

求解分为三步：

+ 解析源文件，抽取段落、图表与标题层级；
+ 依据模板规则生成约束；
+ 调用线性规划求解，回填参数并重新布局。

若布局阶段出现溢出，则把溢出量作为惩罚项加入目标函数，迭代至收敛。

== 复杂度

对于 $n$ 个段落、$m$ 个浮动体，约束规模为 $O(n + m)$，单次求解在毫秒级完成。

#theorem(title: "收敛性")[
  若惩罚项系数单调递增且目标函数下有界，则迭代序列必收敛到可行解。
]

#proof[
  目标函数单调不增且有下界，由单调收敛定理即得。
]

= 实验

== 数据集

实验使用 120 份中文文档，涵盖报告、论文与讲义三类，平均 18 页。基线为手工排版与两款主流模板系统。

== 结果

如@tab:result 所示，本文方法在返工率与耗时两项指标上均优于基线。

#figure(
  align(center)[
    #table(
      columns: (auto, auto, auto, auto),
      align: (left, center, center, center),
      stroke: none,
      table.hline(),
      table.header([方法], [返工率], [平均耗时], [页数偏差]),
      table.hline(stroke: 0.5pt),
      [手工排版], [23%], [42 min], [0],
      [模板 A], [15%], [18 min], [2],
      [模板 B], [11%], [12 min], [1],
      [本文], [6%], [7 min], [1],
      table.hline(),
    )
  ],
  caption: [不同方法的排版效果对比],
) <tab:result>

== 讨论

返工率的下降主要来自编号与文献的自动化；页数偏差仍未完全消除，原因是图片尺寸由作者提供，求解器只能缩放不能重绘。后续可以引入图片内容感知的裁剪策略。

= 结论

本文把中文文档排版表述为约束求解问题，并在真实文档上验证了有效性。未来工作包括：支持双栏与横排混排、把约束模型扩展到幻灯片、以及提供可解释的失败诊断。

#bibliography("refs.bib", style: "gb-7714-2015-numeric", title: [参考文献], full: true)
