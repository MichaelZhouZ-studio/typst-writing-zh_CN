// ============================================================
// 思源版（默认/商用）：本目录为顶层思源字族模板，与 classic/ 方正版自用并存，勿互相覆盖；选版按 SKILL.md 工作流第 0 步。
// 字体策略：思源黑体 / 思源宋体（SIL OFL 1.1 可商用）；西文由 Lato 接管（covers: "latin-in-cjk"）。
// ============================================================
// 中文简历模板 · 时间轴单栏（A4）· Typst 0.15
// 骨架：单栏 ATS 友好；日期左栏 + 圆点节点 + 右侧经历，窄栏自动降级为日期在标题上方
// 思想来源：宽度自适应降级与跨页时间轴（golixp-resume-zh-cn）、单栏语义结构与章节细线（basic-resume）；
//   码与示例内容独立编写。
// 用法：改 LANG（"zh" / "en"）、THEME 与 CV 字典；无图片、无第三方包依赖。
// 编译：typst compile zh-cv-timeline.typ
// ============================================================

#let FONTSET = "source" // 供 typst_lint.py 按 source 分支校验

#let LANG = "zh" // "zh" 或 "en"
#let THEME = "ink" // ink / ocean / clay
#let CV-THEMES = (
  "ink": (
    name: "墨黑", accent: rgb("#2b4c6f"), ink: rgb("#1d2730"),
    muted: rgb("#667482"), rule: rgb("#d9e0e7"), wash: rgb("#f2f5f8"),
  ),
  "ocean": (
    name: "海蓝", accent: rgb("#0d6e78"), ink: rgb("#1b2f33"),
    muted: rgb("#5e7578"), rule: rgb("#d4e4e4"), wash: rgb("#eef6f5"),
  ),
  "clay": (
    name: "陶土", accent: rgb("#a15338"), ink: rgb("#332720"),
    muted: rgb("#7b6b60"), rule: rgb("#e6dcd4"), wash: rgb("#faf3ee"),
  ),
)
#let T = CV-THEMES.at(THEME)

#let S-SANS = ("Source Han Sans",)
#let S-SERIF = ("Source Han Serif SC",)
#let F-LATIN = (name: "Lato", covers: "latin-in-cjk")
#let name-font = (F-LATIN, ..S-SERIF)
#let body-font = (F-LATIN, ..S-SANS)

#let strong-ink(body) = text(font: body-font, weight: "bold", fill: T.ink, body)
#let accent-ink(body) = text(font: body-font, weight: "medium", fill: T.accent, body)

#let LABELS = (
  "zh": (summary: "个人概述", experience: "工作经历", project: "项目经历", education: "教育背景", skills: "技能与证书"),
  "en": (summary: "Summary", experience: "Experience", project: "Projects", education: "Education", skills: "Skills & Certificates"),
)
#let L = LABELS.at(LANG)

// ---------- 示例数据（中性虚构，独立编写） ----------
#let CV-ZH = (
  name: "周予安",
  role: "数据运营 / 报告撰写",
  contacts: ("138-0000-1111", "zhou.yuan@example.com", "成都", "example.com/zhou"),
  summary: [
    关注公共文化与体育服务的数据整理与报告撰写，擅长把分散的报名、签到与反馈记录整理成可复用的指标口径，
    并用简明图表支撑活动复盘与下一步排期。工作习惯是先核对数据边界，再动笔成文。
  ],
  experience: (
    (
      period: "2023.07 – 至今",
      title: "运营分析助理",
      org: "锦江文体服务中心",
      items: (
        [按周汇总 20 余场公共活动的报名、到场与满意度数据，统一口径后输出月度简报],
        [为场馆预约系统整理字段说明与异常记录，协助技术方缩短对账时间],
        [参与年度服务报告的数据核验与图表编排，负责附注与来源标注],
      ),
    ),
    (
      period: "2022.05 – 2023.06",
      title: "内容编辑（实习）",
      org: "城市观察编辑部",
      items: (
        [整理采访录音与公开统计数据，完成 12 篇生活服务类稿件的资料核对],
        [建立选题与素材台账，按来源、日期和授权状态分类归档],
      ),
    ),
  ),
  project: (
    (
      period: "2024.03",
      title: "社区赛事服务满意度问卷分析",
      org: "自主立项",
      items: ([设计 15 题问卷，回收 420 份有效样本，按年龄与频次交叉汇总并输出改进清单]),
    ),
  ),
  education: (
    (
      period: "2018.09 – 2022.06",
      title: "统计学 · 本科",
      org: "西岭大学",
      items: ([主修应用统计、数据可视化与调查设计]),
    ),
  ),
  skills: (
    ("工具", ("Excel 透视表", "Python 数据处理", "Typst", "PPT 图表")),
    ("证书", ("普通话二级甲等", "计算机二级（优秀）")),
  ),
)

#let CV-EN = (
  name: "Zhou Yuan",
  role: "Operations Analyst / Report Writing",
  contacts: ("+86 138-0000-1111", "zhou.yuan@example.com", "Chengdu", "example.com/zhou"),
  summary: [
    Data operations professional focused on public culture and sports services. Turns scattered registration,
    attendance and feedback logs into consistent metric definitions, and writes concise reports that support
    event reviews and scheduling decisions.
  ],
  experience: (
    (
      period: "Jul 2023 – Present",
      title: "Operations Analysis Assistant",
      org: "Jinjiang Culture & Sports Center",
      items: (
        [Consolidated registration, attendance and satisfaction data for 20+ monthly public events],
        [Documented booking-system fields and exception logs to shorten monthly reconciliation],
        [Verified figures and prepared charts with source notes for the annual service report],
      ),
    ),
    (
      period: "May 2022 – Jun 2023",
      title: "Editorial Intern",
      org: "City Watch Desk",
      items: (
        [Transcribed interviews and verified public statistics for 12 service feature articles],
        [Built a topic and asset ledger categorised by source, date and usage rights],
      ),
    ),
  ),
  project: (
    (
      period: "Mar 2024",
      title: "Community Event Satisfaction Survey",
      org: "Self-initiated",
      items: ([Designed a 15-question survey, analysed 420 valid responses by age and frequency, and drafted improvements]),
    ),
  ),
  education: (
    (
      period: "Sep 2018 – Jun 2022",
      title: "B.Sc. in Statistics",
      org: "Xiling University",
      items: ([Coursework in applied statistics, data visualisation and survey design]),
    ),
  ),
  skills: (
    ("Tools", ("Excel PivotTables", "Python data wrangling", "Typst", "Slide charts")),
    ("Certificates", ("Mandarin Level 2-A", "Computer Level 2 (Excellent)")),
  ),
)

#let CV = if LANG == "en" { CV-EN } else { CV-ZH }

// ---------- 组件 ----------

// 章节标题：小号大字距 + 通栏细线（basic-resume 思想）
#let section-title(title) = block(width: 100%, above: 1.6em, below: 0.7em)[
  #text(font: body-font, size: 11.5pt, weight: "bold", fill: T.accent, tracking: 0.12em, title)
  #v(3pt)
  #line(length: 100%, stroke: 0.9pt + T.rule)
]

// 联系方式：超宽自动折为两行，行首行尾不留分隔符
#let contact-row(items) = layout(region => {
  let sep = text(fill: T.rule)[ | ]
  let one = items.map(box).join(sep)
  if measure(one).width <= region.width { return one }
  let half = calc.ceil(items.len() / 2)
  items.slice(0, half).map(box).join(sep)
    + v(3pt, weak: true)
    + items.slice(half).map(box).join(sep)
})

// 时间轴条目：按实测日期宽度与可用宽度决定是否窄栏降级
#let timeline-entry(e) = {
  let date-body = text(font: body-font, size: 9.2pt, fill: T.muted, number-width: "tabular", e.period)
  let bullets = if type(e.items) == array { e.items } else { (e.items,) }
  let detail = [
    #strong-ink[#e.title]
    #if "org" in e and e.org != "" [
      #h(6pt)
      #text(size: 9.2pt, fill: T.muted)[#e.org]
    ]
    #v(3pt)
    #set list(marker: text(fill: T.accent, size: 7.5pt)[▪], body-indent: 0.75em, spacing: 6pt)
    #for it in bullets [ - #it ]
  ]
  layout(region => {
    let date-w = measure(date-body).width
    // 正文列不足约 12 汉字宽时，日期改排到标题上方
    if date-w + 12em.to-absolute() + 24pt > region.width {
      return [
        #date-body
        #v(2pt, weak: true)
        #detail
      ]
    }
    grid(
      columns: (date-w + 8pt, 12pt, 1fr),
      column-gutter: (0pt, 6pt),
      align: (right + top, center + top, left + top),
      [#date-body],
      [#circle(radius: 2.8pt, fill: T.accent)],
      grid.cell(inset: (left: 4pt), detail),
    )
  })
}

// ---------- 页面 ----------
#set document(title: CV.name + " · " + CV.role, author: CV.name)
#set text(lang: "zh", region: "CN", font: body-font, size: 10pt, fill: T.ink)
#set page(paper: "a4", margin: (x: 2.2cm, top: 2.0cm, bottom: 1.9cm))
#set par(leading: 0.65em, spacing: 0.55em, justify: false) // 实测约 1.40 倍行距

// 页头
#text(font: name-font, size: 24pt, weight: "bold", fill: T.ink, CV.name)
#v(2pt)
#accent-ink[#CV.role]
#v(6pt)
#text(size: 9pt, fill: T.muted, contact-row(CV.contacts))
#v(4pt)
#line(length: 100%, stroke: 1.4pt + T.accent)

// 概述
#section-title[#L.summary]
#set par(justify: true)
#CV.summary
#v(4pt)
#set par(justify: false)

// 经历类章节
#for (title, entries) in ((L.experience, CV.experience), (L.project, CV.project), (L.education, CV.education)) {
  if entries.len() > 0 [
    #section-title[#title]
    #for e in entries [
      #block(above: 0.55em, below: 0.55em, breakable: true, timeline-entry(e))
    ]
  ]
}

// 技能与证书：分类左对齐、内容右接，窄栏自动换行
#section-title[#L.skills]
#for (group, items) in CV.skills [
  #block(above: 0.35em, below: 0.35em)[
    #grid(columns: (5.5em, 1fr), column-gutter: 0.6em, align: left + top)[
      #text(size: 9.4pt, weight: "bold", fill: T.ink, group)
    ][
      #text(size: 9.4pt, fill: T.muted, items.join(text(fill: T.rule)[" · "]))
    ]
  ]
]
