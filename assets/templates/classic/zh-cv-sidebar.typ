// ============================================================
// 个人自用版（本地字族）：本模板使用需授权的桌面字体族名，可能不适用于商用。
// 可能商用、或全新部署且本机未装对应方正字族时，请使用顶层 assets/templates/ 中的同名模板（思源字族，SIL OFL 1.1）；选版按 SKILL.md 工作流第 0 步。
// ============================================================
// 中文简历模板 · 彩色侧栏双栏（方正字族版，A4）· Typst 0.15
// 与顶层思源版同构：组件、主题、示例一致，仅字族映射不同。
// 字体：方正小标宋（姓名）/ 兰亭黑准黑 M（职位、日期）/ 兰亭黑中黑 DB（强调标题）/
//   兰亭黑 R（正文）；方正各体 weight 均 400，强调一律换字族，禁止 text(weight:"bold")；
//   拉丁字母由 Times New Roman 接管（covers: "latin-in-cjk"）。
// 本机需安装：FZXiaoBiaoSong-B05 / FZLanTingHeiS-R-GB / FZLanTingHeiS-M-GB / FZLanTingHeiS-DB-GB
// 骨架：左侧彩色侧栏（头像位、联系、技能胶囊、语言点评分）+ 右侧主栏（时间轴经历）
// 思想来源：彩色分区双栏（metronic）、主题字典与延展横线/时间轴（impressive-impression）、
//   宽度自适应与集中数据配置（golixp-resume-zh-cn、grotesk-cv）；Typst 代码与示例内容独立编写。
// 用法：改 LANG（"zh" / "en"）、THEME 与 CV 字典；无图片、无第三方包依赖。
// 编译：typst compile zh-cv-sidebar.typ
// ============================================================

#let FONTSET = "founder" // 供 typst_lint.py 按 founder 分支校验

// ---------- 语言与主题（一处切换） ----------
#let LANG = "zh" // "zh" 或 "en"：章节名、标签与示例内容同步切换
// 七主题注册表：与 timeline / data 共用同一组命名，侧栏深色由 golixp 主题主色派生（思想参考，代码独立）
#let THEME = "teal" // teal / ivory / clay / pine / graphite / print / bloom
#let CV-THEMES = (
  "teal": (
    name: "墨青", side: rgb("#0b4a44"), accent: rgb("#08665f"),
    ink: rgb("#263640"), muted: rgb("#50636e"), side-ink: rgb("#eaf5f3"),
    side-muted: rgb("#a9cec9"), rule: rgb("#cbd8d6"), tag-bg: rgb("#e6f2f0"),
  ),
  "ivory": (
    name: "象牙白", side: rgb("#3a3934"), accent: rgb("#141413"),
    ink: rgb("#30302e"), muted: rgb("#5e5d59"), side-ink: rgb("#f7f5ee"),
    side-muted: rgb("#cbc8b8"), rule: rgb("#dedcd1"), tag-bg: rgb("#f0eee4"),
  ),
  "clay": (
    name: "陶土", side: rgb("#7c3c26"), accent: rgb("#ad5034"),
    ink: rgb("#30302e"), muted: rgb("#5e5d59"), side-ink: rgb("#fbefe9"),
    side-muted: rgb("#e3c3b5"), rule: rgb("#dedcd1"), tag-bg: rgb("#f8ebe2"),
  ),
  "pine": (
    name: "松绿", side: rgb("#124a2f"), accent: rgb("#13743b"),
    ink: rgb("#303942"), muted: rgb("#576370"), side-ink: rgb("#eaf5ee"),
    side-muted: rgb("#a9cdb7"), rule: rgb("#cbd3d9"), tag-bg: rgb("#e6f1e9"),
  ),
  "graphite": (
    name: "石墨", side: rgb("#252525"), accent: rgb("#1a1a1a"),
    ink: rgb("#262626"), muted: rgb("#656565"), side-ink: rgb("#f2f2f2"),
    side-muted: rgb("#c2c2c2"), rule: rgb("#dedede"), tag-bg: rgb("#ededed"),
  ),
  "print": (
    name: "黑白打印", side: rgb("#000000"), accent: rgb("#000000"),
    ink: rgb("#000000"), muted: rgb("#444444"), side-ink: rgb("#ffffff"),
    side-muted: rgb("#bbbbbb"), rule: rgb("#888888"), tag-bg: rgb("#f0f0f0"),
  ),
  "bloom": (
    name: "花信", side: rgb("#14408c"), accent: rgb("#1b65ee"),
    ink: rgb("#30353c"), muted: rgb("#4c5e77"), side-ink: rgb("#eaf1fd"),
    side-muted: rgb("#b3c8ea"), rule: rgb("#ccd8ea"), tag-bg: rgb("#e8f0fd"),
  ),
)
#let T = CV-THEMES.at(THEME)

// 按背景亮度自动选黑/白前景（修正亮度公式，取三通道加权）
#let readable-on(bg) = {
  let (r, g, b) = bg.components(alpha: false).map(v => v / 100%)
  let lum = 0.2126 * r + 0.7152 * g + 0.0722 * b
  if lum > 0.45 { rgb("#1f2933") } else { rgb("#ffffff") }
}

// ---------- 字族与字位函数（方正版：换族分层，拉丁字母由 Times 接管） ----------
#let F-WEST = (name: "Times New Roman", covers: "latin-in-cjk")
#let FZ-LT-R = "FZLanTingHeiS-R-GB"
#let FZ-LT-M = "FZLanTingHeiS-M-GB"
#let FZ-LT-DB = "FZLanTingHeiS-DB-GB"

#let name-font = (F-WEST, "FZXiaoBiaoSong-B05")
#let body-font = (F-WEST, FZ-LT-R)
#let role-font = (F-WEST, FZ-LT-M)
#let emph-font = (F-WEST, FZ-LT-DB)

#let strong-ink(body) = text(font: emph-font, fill: T.ink, body)
#let accent-ink(body) = text(font: role-font, fill: T.accent, body)

// ---------- 示例数据（中性虚构，独立编写；替换为你自己的内容） ----------
#let LABELS = (
  "zh": (
    contacts: "联系方式", profile: "个人简介", experience: "工作经历", education: "教育背景",
    project: "项目实践", skills: "专业技能", languages: "语言能力",
    awards: "荣誉证书", present: "至今",
  ),
  "en": (
    contacts: "Contact", profile: "Profile", experience: "Experience", education: "Education",
    project: "Projects", skills: "Skills", languages: "Languages",
    awards: "Awards", present: "Present",
  ),
)
#let L = LABELS.at(LANG)

#let CV-ZH = (
  name: "林知行",
  role: "活动运营专员",
  contacts: ("138-0000-0000", "lin.zhixing@example.com", "上海", "example.com/lin"),
  summary: [
    具备三年线下活动统筹与志愿者协调经验，参与过多场文体赛事及企业发布会的筹备、现场执行与收尾复盘。
    擅长在多岗位并行环境下拆解流程、安排分工并保持信息同步，注重服务细节与应急预案。
  ],
  experience: (
    (
      period: "2023.06 – 至今",
      title: "活动运营专员",
      org: "远帆文化服务有限公司",
      place: "上海",
      items: (
        [负责城市路跑与青少年赛事的志愿者招募、岗前培训与现场分组，单场协调志愿者 60–120 人],
        [制定签到、物资、引导与应急四条线的值班表，赛前完成两轮桌面推演并沉淀检查清单],
        [活动结束后汇总签到率、岗位缺口与参与者反馈，输出复盘报告供下一场复用],
      ),
    ),
    (
      period: "2022.03 – 2023.05",
      title: "项目助理",
      org: "澄明会展策划工作室",
      place: "杭州",
      items: (
        [协助完成三场行业论坛的场地勘测、供应商对接与物料验收],
        [现场负责嘉宾签到与动线引导，及时处理证件补打与议程临时调整],
      ),
    ),
  ),
  education: (
    (
      period: "2018.09 – 2022.06",
      title: "会展经济与管理 · 本科",
      org: "江城大学",
      place: "武汉",
      items: ([主修活动项目管理与服务礼仪；校青年志愿者协会骨干]),
    ),
  ),
  project: (
    (
      period: "2024.04",
      title: "滨江半程马拉松 · 志愿者统筹",
      org: "赛事组委会",
      place: "上海",
      items: ([按补给、检录、完赛三个赛段编排 18 个岗位，绘制到岗时刻表与联络树]),
    ),
  ),
  skills: (
    ("活动执行", ("流程编排", "志愿者管理", "现场应急", "供应商对接")),
    ("办公与设计", ("Excel 排版", "PPT 汇报", "海报排版", "PS 基础")),
  ),
  languages: (("中文", 5), ("英语", 3)),
  awards: ("优秀志愿者领队（2024）", "校级三等奖学金（2021）"),
)

#let CV-EN = (
  name: "Lin Zhixing",
  role: "Event Operations Specialist",
  contacts: ("+86 138-0000-0000", "lin.zhixing@example.com", "Shanghai", "example.com/lin"),
  summary: [
    Event operations professional with three years of experience coordinating on-site delivery and volunteer teams
    for sports events and conferences. Comfortable breaking down run-of-show schedules, aligning cross-functional
    crews, and turning post-event notes into reusable checklists.
  ],
  experience: (
    (
      period: "Jun 2023 – Present",
      title: "Event Operations Specialist",
      org: "Yuanfan Culture Services",
      place: "Shanghai",
      items: (
        [Recruited, trained and assigned 60–120 volunteers per event for city runs and youth tournaments],
        [Built four shift lines covering check-in, logistics, wayfinding and response; ran two tabletop walkthroughs],
        [Compiled attendance, staffing gaps and participant feedback into post-event review reports],
      ),
    ),
    (
      period: "Mar 2022 – May 2023",
      title: "Project Assistant",
      org: "Chengming Exhibition Studio",
      place: "Hangzhou",
      items: (
        [Supported venue surveys, vendor coordination and material inspection for three industry forums],
        [Managed guest check-in and wayfinding on site, resolving badge reprints and agenda changes],
      ),
    ),
  ),
  education: (
    (
      period: "Sep 2018 – Jun 2022",
      title: "B.A. in Event Management",
      org: "Jiangcheng University",
      place: "Wuhan",
      items: ([Coursework in project operations and service design; core member of the volunteer association]),
    ),
  ),
  project: (
    (
      period: "Apr 2024",
      title: "Riverside Half Marathon · Volunteer Lead",
      org: "Event Committee",
      place: "Shanghai",
      items: ([Designed 18 stations across aid, start and finish zones with a shift and contact matrix]),
    ),
  ),
  skills: (
    ("Operations", ("Run-of-show", "Volunteer coordination", "Contingency planning", "Vendors")),
    ("Tools", ("Excel scheduling", "Slide decks", "Layout design", "Photoshop basics")),
  ),
  languages: (("Chinese", 5), ("English", 3)),
  awards: ("Outstanding Volunteer Lead (2024)", "University Scholarship (2021)"),
)

#let CV = if LANG == "en" { CV-EN } else { CV-ZH }

// ---------- 组件 ----------

// 章节小标题 + 按实测宽度延展的横线（学自 impressive-impression，独立实现）
#let side-heading(title) = {
  // 用 grid 的两列让横线自适应剩余宽度，避免 layout(measure) 估算越界
  grid(
    columns: (auto, 1fr),
    column-gutter: 6pt,
    align: horizon,
    text(font: emph-font, size: 10.5pt, fill: T.side-ink, title),
    line(length: 100%, stroke: 0.6pt + T.side-muted),
  )
}

// 头像位：纯 Typst 绘制圆形姓名首字，不依赖外部图片文件
#let avatar-placeholder(name) = {
  let initial = if LANG == "en" {
    upper(name.split(" ").first().clusters().first())
  } else {
    name.clusters().first()
  }
  box(
    width: 74pt, height: 74pt, radius: 50%,
    fill: T.accent, stroke: 2pt + T.side-ink,
    align(center + horizon, text(
      font: emph-font, size: 28pt, fill: rgb("#ffffff"), initial,
    )),
  )
}

// 技能胶囊一行：超宽自动换行，不溢出侧栏
#let skill-tags(items) = {
  let chips = items.map(s => box(
    fill: readable-on(T.side).lighten(82%),
    inset: (x: 4pt, y: 2pt), radius: 3pt,
    text(font: body-font, size: 7.6pt, fill: T.ink, s),
  ))
  chips.join(h(3pt, weak: true) + v(3pt, weak: true))
}

// 语言点评分
#let dot-rating(selected, total: 5) = {
  // 选中点用侧栏前景亮色（side-ink），避免 print 等深色侧栏+深色 accent 时隐形
  let dots = range(total).map(i => box(
    circle(radius: 2.6pt, fill: if i < selected { T.side-ink } else { T.side-muted.transparentize(55%) }),
  ))
  grid(columns: total, column-gutter: 4pt, align: horizon + center, ..dots)
}

// 主栏时间轴条目：左侧时间 + 竖线节点，右侧标题/机构/正文
#let timeline-entry(e) = {
  set text(font: body-font, size: 9.8pt, fill: T.ink)
  grid(
    columns: (76pt, 12pt, 1fr),
    column-gutter: (0pt, 8pt),
    align: (right + top, center + top, left + top),
    // 日期范围不拆开
    box(text(font: role-font, size: 8.8pt, fill: T.muted, number-width: "tabular", e.period)),
    // 圆点节点（不画 height:100% 的竖线，避免撑破流式行高）
    box(width: 8pt, height: 10pt, place(top + center, dy: 3pt, circle(radius: 2.6pt, fill: T.accent))),
    // 内容
    [
      #strong-ink[#e.title]
      #h(6pt)
      #text(size: 9pt, fill: T.muted)[#e.org #if e.place != "" [· #e.place]]
      #v(3pt)
      #set list(marker: text(fill: T.accent, size: 8pt)[▪], body-indent: 0.75em, spacing: 6pt)
      #let bullets = if type(e.items) == array { e.items } else { (e.items,) }
      #for it in bullets [ - #it ]
    ],
  )
}

// ---------- 页面 ----------
#set document(title: CV.name + " · " + CV.role, author: CV.name, description: CV.name + " 的简历（" + CV.role + "）", keywords: ("简历", CV.role))
#set text(lang: "zh", region: "CN") // 全局默认；下方按 LANG 覆盖
#set page(
  paper: "a4", margin: 0pt, fill: rgb("#ffffff"),
  background: place(top + left, rect(width: 174pt, height: 100%, fill: T.side)),
)

#let SIDE-W = 174pt
#let PAD = 22pt

// 侧栏：place 定位，不占主栏流；主栏自然分页，内容增减无需配平
#place(top + left, box(width: SIDE-W)[
  #pad(left: PAD, right: PAD, top: 26pt, bottom: 22pt)[
    #set text(font: body-font, size: 9.2pt, fill: T.side-ink, lang: LANG, region: if LANG == "zh" { "CN" } else { "US" })
    #set par(leading: 0.65em, spacing: 0.55em, justify: false)
    #align(center, avatar-placeholder(CV.name))
    #v(10pt)
    #align(center, text(font: name-font, size: 20pt, fill: T.side-ink, CV.name))
    #v(3pt)
    #align(center, text(font: role-font, size: 10.5pt, fill: T.side-muted, CV.role))
    #v(16pt)

    #side-heading[#L.contacts]
    #v(6pt)
    #for c in CV.contacts [
      #box(width: 100%, text(size: 8.6pt, fill: T.side-ink, c))
      #v(4pt)
    ]
    #v(14pt)

    #for (group, items) in CV.skills [
      #side-heading[#group]
      #v(6pt)
      #skill-tags(items)
      #v(14pt)
    ]

    #side-heading[#L.languages]
    #v(7pt)
    #for (lang, level) in CV.languages [
      #grid(columns: (1fr, auto), align: horizon)[
        #text(size: 9pt, fill: T.side-ink, lang)
      ][
        #dot-rating(level)
      ]
      #v(6pt)
    ]
    #v(10pt)

    #side-heading[#L.awards]
    #v(6pt)
    #for a in CV.awards [
      #box(width: 100%, text(size: 8.6pt, fill: T.side-muted, a))
      #v(4pt)
    ]
  ]
]
)

// 主栏：自然流式排版
#pad(left: SIDE-W + 20pt, right: 26pt, top: 26pt, bottom: 22pt)[
  #set text(font: body-font, size: 10pt, fill: T.ink, lang: LANG, region: if LANG == "zh" { "CN" } else { "US" })
  #set par(leading: 0.65em, spacing: 0.55em, justify: false)

  #accent-ink[#box(fill: T.tag-bg, inset: (x: 9pt, y: 4pt), radius: 3pt, text(font: emph-font, size: 12pt)[#L.profile])]
  #v(8pt)
  #set par(justify: true)
  #CV.summary
  #v(20pt)

  #for (title, entries) in ((L.experience, CV.experience), (L.project, CV.project), (L.education, CV.education)) {
    if entries.len() > 0 [
      #block(width: 100%, below: 4pt)[
        #text(font: emph-font, size: 12.5pt, fill: T.accent, title)
        #line(length: 100%, stroke: 0.8pt + T.rule)
      ]
      #for e in entries [
        #timeline-entry(e)
        #v(12pt)
      ]
      #v(6pt)
    ]
  }
]
