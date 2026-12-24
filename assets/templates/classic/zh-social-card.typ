// ============================================================
// 个人自用版（本地字族）：本模板使用需授权的桌面字体族名，可能不适用于商用。
// 可能商用、或全新部署且本机未装对应方正字族时，请使用顶层 assets/templates/ 中的同名模板（思源字族，SIL OFL 1.1）；选版按 SKILL.md 工作流第 0 步。
// ============================================================
// 中文社媒图文卡模板（方正字族版，3:5 竖版卡）· Typst 0.15
// 与顶层思源版同构：组件、主题、示例一致，仅字族映射不同。
// 字体：全部方正兰亭黑家族：纤黑 EL（大标题）/准黑 M（卡标题）/中黑 DB（强调胶囊）/
//   兰亭黑 R（正文）。方正各体 weight 均 400，强调一律换字族，禁止 text(weight:"bold")。
// 本机需安装：FZLanTingHeiS-EL-GB / FZLanTingHeiS-M-GB / FZLanTingHeiS-DB-GB / FZLanTingHeiS-R-GB
// 编译：typst compile zh-social-card.typ "card-{p}.png" --ppi 150
// 依赖：无第三方包
// ============================================================
#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验

// ---------- 主题（一份文档一套；改 THEME 换肤） ----------
#let CARD-THEMES = (
  "rednote": (name: "笔记红", bg: rgb("#fffdf6"), ink: rgb("#333333"), accent: rgb("#ff6b6b"), highlight: rgb("#fff3b8"), muted: rgb("#8a8a8a")),
  "mint":    (name: "薄荷", bg: rgb("#f7fbf8"), ink: rgb("#2b3a33"), accent: rgb("#2e8b6f"), highlight: rgb("#d8f3e4"), muted: rgb("#7f9188")),
  "lavender":(name: "雾紫", bg: rgb("#fbfaff"), ink: rgb("#302d3d"), accent: rgb("#7b6bb5"), highlight: rgb("#ece6fb"), muted: rgb("#8d8a9c")),
)
#let THEME = "rednote"
#let CT = CARD-THEMES.at(THEME)

// ---------- 字族（思源版，黑体单族字重分层） ----------
#let FZ-LT-EL = "FZLanTingHeiS-EL-GB"
#let FZ-LT-M = "FZLanTingHeiS-M-GB"
#let FZ-LT-DB = "FZLanTingHeiS-DB-GB"
#let S-SANS = ("FZLanTingHeiS-R-GB",)
#let F-RAW = ("DejaVu Sans Mono", "Consolas", "FZLanTingHeiS-R-GB")

// 字位函数
#let strong-ink(body) = text(font: FZ-LT-DB, fill: CT.ink, body)
#let accent-word(body) = text(font: FZ-LT-DB, fill: CT.accent, body)

// ---------- 页面（3:5 卡，一页一卡） ----------
#set document(title: "社媒图文卡", author: "作者", description: "社媒图文卡模板", keywords: ("社媒图文", "知识卡片"))
#set page(
  width: 480pt, height: 800pt,
  margin: (x: 34pt, y: 40pt),
  fill: CT.bg,
  footer: context [
    #set text(size: 8.5pt, font: S-SANS, fill: CT.muted)
    #grid(columns: (1fr, auto), align: (left + horizon, right + horizon))[
      #box(fill: CT.accent, inset: (x: 7pt, y: 3pt), radius: 2pt, text(fill: rgb("#ffffff"), size: 8.5pt)[\@作者名])
    ][
      #text(fill: CT.muted)[#counter(page).display("01", both: true)]
    ]
    #v(-4pt)
  ],
)
#set text(lang: "zh", region: "CN", font: S-SANS, size: 13.5pt, fill: CT.ink)
#set par(leading: 0.85em, spacing: 0.8em, first-line-indent: 0em, justify: false)
#set list(indent: 0.5em, body-indent: 0.6em, marker: text(fill: CT.accent, font: FZ-LT-DB)[▪])
#show raw: set text(font: F-RAW, size: 11pt)
#show raw.where(block: true): it => block(
  width: 100%, fill: rgb("#2d2d2d"), inset: 12pt, radius: 4pt,
  text(fill: rgb("#f8f8f2"), it),
)
#show highlight: it => box(fill: CT.highlight, inset: (x: 2pt, y: 0pt), radius: 1.5pt, it)

// ---------- 封面卡 ----------
#let cover(title, subtitle: none, author: none, tagline: none) = {
  align(center + horizon)[
    #if tagline != none [
      #box(fill: CT.accent, inset: (x: 10pt, y: 4pt), radius: 3pt,
        text(fill: rgb("#ffffff"), size: 11pt, font: FZ-LT-M)[#tagline])
      #v(22pt)
    ]
    #text(font: FZ-LT-EL, size: 34pt, fill: CT.ink)[#title]
    #if subtitle != none [
      #v(10pt)
      #text(size: 15pt, weight: "regular", fill: CT.muted)[#subtitle]
    ]
    #if author != none [
      #v(26pt)
      #box(fill: CT.accent, inset: (x: 14pt, y: 6pt), radius: 12pt,
        text(fill: rgb("#ffffff"), size: 12pt, font: FZ-LT-M)[#author])
    ]
  ]
}

// ---------- 内容页节标题（编号胶囊 + 标题） ----------
#let card-title(num, title) = block(width: 100%, above: 1.2em, below: 0.8em)[
  #grid(columns: (auto, 1fr), column-gutter: 9pt, align: horizon)[
    #box(fill: CT.accent, width: 22pt, inset: (y: 4pt), radius: 3pt,
      align(center, text(fill: rgb("#ffffff"), size: 11pt, font: FZ-LT-DB)[#num]))
  ][
    #text(font: FZ-LT-M, size: 16.5pt, fill: CT.ink)[#title]
  ]
  #v(3pt)
  #line(length: 100%, stroke: 1.6pt + CT.accent)
]

// ---------- 要点卡（浅底面板） ----------
#let point-card(title: none, body) = block(
  width: 100%, fill: CT.highlight.lighten(40%),
  stroke: (left: 3pt + CT.accent, rest: none),
  inset: (left: 12pt, right: 12pt, top: 10pt, bottom: 10pt),
  radius: 3pt, above: 1.1em, below: 1.1em, breakable: false,
)[
  #if title != none [
    #accent-word[#title]
    #v(0.35em)
  ]
  #body
]

// ============================================================
// 以下为示例内容（自拟），使用时整段替换；一页一卡
// ============================================================

#cover(
  [Typst 三分钟#linebreak()排一张课程表],
  subtitle: [把每周日程变成一张好看的图],
  author: [\@作者名],
  tagline: [效率工具 · 第 01 篇],
)

#pagebreak()

#card-title("1", [先想清楚这张表给谁看])

自己复习用，还是发给同学共享？*给自己*就突出节次时间；*共享*就把教室写进格子。一张卡只解决一个场景，别贪多。

#point-card(title: [三个信息层级])[
  - *必须一眼看到*：课名与时间
  - *第二眼*：教室、单双周
  - *补充*：图例与备注
]

#card-title("2", [配色只留一种强调色])

全部格子用同一色系，用*深浅*区分课程类型；再多的颜色只会让重点消失。想让某门课跳出来，改它的色块左边的竖条就够了。

#point-card(title: [为什么用 Typst 而不是截图 App])[
  改一节课的名字，重新编译只要一秒；排版是代码，随时改、随时复用，下学期换个数据又是一张新表。
]

#card-title("3", [导出成图直接发])

`typst compile timetable.typ "card-{p}.png" --ppi 150`，每页一张 PNG，比例正好适配手机竖屏。

#point-card(title: [写代码不如留个模板])[
  把这张卡的源码存下来，下学期只改数据行。*排版的复利*，是省下来的每次一小时。
]
