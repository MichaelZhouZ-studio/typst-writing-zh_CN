// ============================================================
// 个人自用版（本地字族）：本模板使用需授权的桌面字体族名，可能不适用于商用。
// 可能商用、或全新部署且本机未装对应方正字族时，请使用顶层 assets/templates/ 中的同名模板（思源字族，SIL OFL 1.1）；选版按 SKILL.md 工作流第 0 步。
// ============================================================
// 中文简历模板 · 时间轴单栏（方正字族版，A4）· Typst 0.15
// 与顶层思源版同构：组件、主题、示例一致，仅字族映射不同。
// 字体：方正书宋（姓名）/ 方正兰亭黑 R（正文）/ 兰亭黑 M（职位、强调）/ 兰亭黑 DB（章节标题、条目名）；
//   方正各体 weight 均 400，强调一律换字族，禁止 text(weight:"bold")；拉丁字母由 Times New Roman 接管。
// 本机需安装：FZShuSong-Z01 / FZLanTingHeiS-R-GB / FZLanTingHeiS-M-GB / FZLanTingHeiS-DB-GB
// 骨架：单栏 ATS 友好；日期左栏 + 圆点节点 + 右侧经历，窄栏自动降级为日期在标题上方
// 本模板已并入原 zh-cv-ats 的 ATS 特性（ligatures:false、纯文本语义结构），单栏只保留这一套时间轴骨架。
// 思想来源：宽度自适应降级与跨页时间轴（golixp-resume-zh-cn）、单栏语义结构与章节细线（basic-resume）；
//   码与示例内容独立编写。
// 用法：改 LANG（"zh" / "en"）、THEME（七主题之一）与 CV 字典；无图片、无第三方包依赖。
// 编译：typst compile zh-cv-timeline.typ
// ============================================================

#let FONTSET = "founder" // 供 typst_lint.py 按 founder 分支校验

#let LANG = "zh" // "zh" 或 "en"
// 七主题注册表：与 data / sidebar 共用同一组命名，色值取自 golixp 原库主题（思想参考，代码独立）
#let THEME = "teal" // teal / ivory / clay / pine / graphite / print / bloom
#let CV-THEMES = (
  "teal": (
    name: "墨青", accent: rgb("#08665f"), ink: rgb("#263640"),
    muted: rgb("#50636e"), rule: rgb("#cbd8d6"), wash: rgb("#eef5f4"),
  ),
  "ivory": (
    name: "象牙白", accent: rgb("#141413"), ink: rgb("#30302e"),
    muted: rgb("#5e5d59"), rule: rgb("#dedcd1"), wash: rgb("#faf9f5"),
  ),
  "clay": (
    name: "陶土", accent: rgb("#ad5034"), ink: rgb("#30302e"),
    muted: rgb("#5e5d59"), rule: rgb("#dedcd1"), wash: rgb("#f0eee6"),
  ),
  "pine": (
    name: "松绿", accent: rgb("#13743b"), ink: rgb("#303942"),
    muted: rgb("#576370"), rule: rgb("#cbd3d9"), wash: rgb("#eef4f0"),
  ),
  "graphite": (
    name: "石墨", accent: rgb("#1a1a1a"), ink: rgb("#262626"),
    muted: rgb("#656565"), rule: rgb("#dedede"), wash: rgb("#f3f3f3"),
  ),
  "print": (
    name: "黑白打印", accent: rgb("#000000"), ink: rgb("#000000"),
    muted: rgb("#444444"), rule: rgb("#888888"), wash: rgb("#ffffff"),
  ),
  "bloom": (
    name: "花信", accent: rgb("#1b65ee"), ink: rgb("#30353c"),
    muted: rgb("#4c5e77"), rule: rgb("#ccd8ea"), wash: rgb("#eef3fc"),
  ),
)
#let T = CV-THEMES.at(THEME)
// ATS 友好：关闭连字，避免文本提取误读（原 ATS 模板并入）
#let ATS-FRIENDLY = true

#let F-WEST = (name: "Times New Roman", covers: "latin-in-cjk")
#let FZ-LT-R = "FZLanTingHeiS-R-GB"
#let FZ-LT-M = "FZLanTingHeiS-M-GB"
#let FZ-LT-DB = "FZLanTingHeiS-DB-GB"
#let name-font = (F-WEST, "FZShuSong-Z01")
#let body-font = (F-WEST, FZ-LT-R)
#let medium-font = (F-WEST, FZ-LT-M)
#let emph-font = (F-WEST, FZ-LT-DB)

#let strong-ink(body) = text(font: emph-font, fill: T.ink, body)
#let accent-ink(body) = text(font: medium-font, fill: T.accent, body)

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
  #text(font: emph-font, size: 11.5pt, fill: T.accent, tracking: 0.12em, title)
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
#set document(title: CV.name + " · " + CV.role, author: CV.name, description: CV.name + " 的简历（" + CV.role + "）", keywords: ("简历", CV.role))
#set text(lang: "zh", region: "CN", font: body-font, size: 10pt, fill: T.ink,
  ligatures: if ATS-FRIENDLY { false } else { true })
#set page(paper: "a4", margin: (x: 2.2cm, top: 2.0cm, bottom: 1.9cm))
#set par(leading: 0.65em, spacing: 0.55em, justify: false) // 实测约 1.40 倍行距

// 页头
#text(font: name-font, size: 24pt, fill: T.ink, CV.name)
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
      #text(font: emph-font, size: 9.4pt, fill: T.ink, group)
    ][
      #text(size: 9.4pt, fill: T.muted, items.join(text(fill: T.rule)[" · "]))
    ]
  ]
]
