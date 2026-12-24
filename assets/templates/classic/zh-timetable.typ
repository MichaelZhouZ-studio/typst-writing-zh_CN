// ============================================================
// 个人自用版（本地字族）：本模板使用需授权的桌面字体族名，可能不适用于商用。
// 可能商用、或全新部署且本机未装对应方正字族时，请使用顶层 assets/templates/ 中的同名模板（思源字族，SIL OFL 1.1）；选版按 SKILL.md 工作流第 0 步。
// ============================================================
// 中文课程表/周计划模板（方正字族版，A4 横版）· Typst 0.15
// 与顶层思源版同构：布局、组件、示例一致，仅字族映射不同。
// 字体：全部方正兰亭黑家族（ASCII 族名）：
//   FZLanTingHeiS-EL-GB 纤黑（大标题）｜FZLanTingHeiS-R-GB 兰亭黑（正文/备注）
//   FZLanTingHeiS-M-GB 准黑（表头/课名）｜FZLanTingHeiS-DB-GB 中黑（强调/图例）
// 本机需安装：方正兰亭黑家族
// 编译：typst compile zh-timetable.typ
// 依赖：无第三方包
// ============================================================

#let FONTSET = "founder" // 方正版标记：供 typst_lint.py 按 founder 分支校验

// ---------- 字族（方正兰亭黑） ----------
#let FZ-LT-EL = "FZLanTingHeiS-EL-GB"
#let FZ-LT-R = "FZLanTingHeiS-R-GB"
#let FZ-LT-M = "FZLanTingHeiS-M-GB"
#let FZ-LT-DB = "FZLanTingHeiS-DB-GB"
#let F-HEAD = FZ-LT-R
#let F-BODY = FZ-LT-R
#let hei(body) = text(font: FZ-LT-M, body)
#let hei-strong(body) = text(font: FZ-LT-DB, body)

// ---------- 配色（课程分类色，一份表一种色系；改 COURSES 换） ----------
#let COURSES = (
  lecture: rgb("#45578b"),  // 讲授
  lab: rgb("#2e6b4f"),      // 实验/实践
  seminar: rgb("#9b5a2e"),  // 研讨/讨论
  sport: rgb("#a6191f"),    // 体育
  other: rgb("#6c7183"),    // 其他
)

// ---------- 时间与星期（按需修改） ----------
#let SLOTS = (
  [第一节#linebreak()8:00–9:40], [第二节#linebreak()10:00–11:40], [第三节#linebreak()14:00–15:40],
  [第四节#linebreak()16:00–17:40], [第五节#linebreak()19:00–20:40],
)
#let DAYS = ("周一", "周二", "周三", "周四", "周五")

// ---------- 课程格（色块 + 课名 + 教室） ----------
#let course-cell(kind, name, room: none, note: none) = block(
  width: 100%, fill: COURSES.at(kind).lighten(88%),
  stroke: (left: 3pt + COURSES.at(kind), rest: none),
  inset: (x: 7pt, y: 6pt), breakable: false,
)[
  #set par(justify: false, leading: 0.55em, spacing: 0.4em, first-line-indent: 0em)
  #text(font: F-HEAD, size: 9.5pt, fill: COURSES.at(kind), weight: "bold")[#name]
  #if room != none [#text(font: F-HEAD, size: 8.5pt, fill: rgb("#4a4a4a"))[#room]]
  #if note != none [#text(size: 8pt, fill: rgb("#4a4a4a"), font: F-BODY)[#note]]
]

// 空格
#let free-cell = align(center, text(fill: rgb("#c0c0c0"), size: 9pt)[—])

// ---------- 全局样式（A4 横版） ----------
#set document(title: "课程表模板", author: "姓名", description: "课程表模板", keywords: ("课程表", "Typst"))
#set page(
  paper: "a4", flipped: true,
  margin: (x: 12mm, y: 12mm),
  footer: context [
    #set text(size: 8.5pt, fill: rgb("#737373"), font: F-HEAD)
    #align(center, counter(page).display("1 / 1", both: true))
  ],
)
#set text(lang: "zh", region: "CN", font: F-BODY, size: 10.5pt, fill: rgb("#1f1f1f"))
#set par(leading: 0.7em, spacing: 0.7em, first-line-indent: 0em, justify: false)

// ---------- 表格 ----------
#let timetable-table(data) = {
  let cells = (
    table.cell(fill: rgb("#f2f2ee"))[],
  )
  for d in DAYS {
    cells.push(text(font: F-HEAD, size: 11pt, weight: "bold")[#d])
  }
  for r in range(SLOTS.len()) {
    cells.push(table.cell(fill: rgb("#f7f7f3"))[
      #align(center, text(font: F-HEAD, size: 8.5pt, fill: rgb("#4a4a4a"), SLOTS.at(r)))
    ])
    for c in range(DAYS.len()) {
      let v = data.at(r).at(c, default: none)
      cells.push(if v == none { free-cell } else { v })
    }
  }
  table(
    columns: (11%, auto, auto, auto, auto, auto),
    stroke: 0.6pt + rgb("#d0d0d0"),
    inset: 4pt,
    align: center + horizon,
    ..cells,
  )
}

// ============================================================
// 以下为示例内容（自拟），使用时整段替换
// ============================================================

#align(center)[
  #text(font: FZ-LT-EL, size: 18pt)[2026–2027 学年第一学期课程表]
  #v(2pt)
  #text(font: F-HEAD, size: 10pt, fill: rgb("#6c7183"))[新闻传播学院 · 2025 级 3 班 · 第 1–16 周]
  #v(10pt)
]

#timetable-table((
  // 周一
  (
    course-cell("lecture", [传播学概论], room: [教三 201], note: [第 1–12 周]),
    course-cell("lab", [数据可视化实训], room: [机房 A305], note: [单周]),
    none, none, none,
  ),
  // 周二
  (
    course-cell("lecture", [线性代数], room: [教二 108]),
    course-cell("seminar", [新闻采写工作坊], room: [融媒体中心], note: [双周]),
    course-cell("lecture", [英语视听说], room: [语音室 4], note: [第 1–16 周]),
    none, none,
  ),
  // 周三
  (
    none,
    course-cell("lecture", [线性代数], room: [教二 108]),
    course-cell("sport", [羽毛球], room: [体育馆 2 层], note: [第 3–14 周]),
    none, none,
  ),
  // 周四
  (
    course-cell("lecture", [马克思主义基本原理], room: [教一 305]),
    none,
    course-cell("lab", [摄影基础实训], room: [暗房 B102], note: [单周]),
    course-cell("seminar", [学术规范与论文写作], room: [教四 210], note: [双周]),
    none,
  ),
  // 周五
  (
    none,
    course-cell("lecture", [新媒体用户研究], room: [教三 401], note: [第 1–10 周]),
    none,
    none,
    course-cell("other", [年级大会 / 班会], room: [报告厅], note: [每两周一次]),
  ),
  // 第五节（晚间）整行为空则可省略；此处保留一行示例
  (none, none, none, none, none),
))

#v(8pt)
#align(left)[
  #text(size: 8.5pt, fill: rgb("#6c7183"))[
    *图例*：#box(fill: COURSES.lecture.lighten(88%), stroke: (left: 3pt + COURSES.lecture), inset: (x: 5pt, y: 3pt))[#text(font: F-HEAD, size: 8.5pt)[讲授]]　#box(fill: COURSES.lab.lighten(88%), stroke: (left: 3pt + COURSES.lab), inset: (x: 5pt, y: 3pt))[#text(font: F-HEAD, size: 8.5pt)[实验]]　#box(fill: COURSES.seminar.lighten(88%), stroke: (left: 3pt + COURSES.seminar), inset: (x: 5pt, y: 3pt))[#text(font: F-HEAD, size: 8.5pt)[研讨]]　#box(fill: COURSES.sport.lighten(88%), stroke: (left: 3pt + COURSES.sport), inset: (x: 5pt, y: 3pt))[#text(font: F-HEAD, size: 8.5pt)[体育]]　#box(fill: COURSES.other.lighten(88%), stroke: (left: 3pt + COURSES.other), inset: (x: 5pt, y: 3pt))[#text(font: F-HEAD, size: 8.5pt)[其他]]
  ]
]
