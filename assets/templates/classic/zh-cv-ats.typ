// ============================================================
// 个人自用版（本地字族）：本模板使用需授权的桌面字体族名，可能不适用于商用。
// 可能商用、或全新部署且本机未装对应方正字族时，请使用顶层 assets/templates/ 中的同名模板（思源字族，SIL OFL 1.1）；选版按 SKILL.md 工作流第 0 步。
// ============================================================
// 中文简历模板 · 极简单栏 ATS 友好（方正字族版，A4）· Typst 0.15
// 与顶层思源版同构：组件、示例一致，仅字族映射不同。
// 字体：方正黑体（姓名与章节标题，FZHei-B01）/ 方正兰亭黑 R（正文）；
//   方正各体 weight 均 400，强调一律换字族，禁止 text(weight:"bold")；拉丁字母由 Times New Roman 接管。
// 本机需安装：FZHei-B01 / FZLanTingHeiS-R-GB
// 骨架：单栏、无图标无彩色块、关闭连字；smallcaps 章节细线 + 两行两列定位原语
// 思想来源：ATS 优先的单栏语义结构、ligatures:false、2×2 定位原语、日期助手（basic-resume）；代码独立编写。
// 用法：改 LANG / CV；适合企业 ATS 系统自动筛选与需要纯文本解析的投递渠道。
// 编译：typst compile zh-cv-ats.typ
// ============================================================

#let FONTSET = "founder" // 供 typst_lint.py 按 founder 分支校验

#let LANG = "zh" // "zh" 或 "en"
#let F-WEST = (name: "Times New Roman", covers: "latin-in-cjk")
#let FZ-LT-R = "FZLanTingHeiS-R-GB"
#let body-font = (F-WEST, FZ-LT-R)
#let name-font = (F-WEST, "FZHei-B01")
#let ACCENT = rgb("#23405c")

#let LABELS = (
  "zh": (education: "教育背景", experience: "工作经历", projects: "项目经历", skills: "专业技能", awards: "荣誉与证书"),
  "en": (education: "Education", experience: "Experience", projects: "Projects", skills: "Skills", awards: "Awards & Certificates"),
)
#let L = LABELS.at(LANG)

// 通用定位原语（basic-resume 思想，独立实现）
#let two-by-two(top-left, top-right, bottom-left, bottom-right) = [
  #top-left #h(1fr) #top-right \
  #bottom-left #h(1fr) #bottom-right
]
#let one-by-two(left, right) = [#left #h(1fr) #right]

// 日期连接：连字已关闭，用长破折号而非 ---
#let date-span(start, end) = if start == "" { end } else { start + sym.dash.em + " " + end }

// ---------- 示例数据（中性虚构，独立编写） ----------
#let CV-ZH = (
  name: "沈若辰",
  role: "行政与活动协调",
  contacts: ("138-0000-3333", "shen.ruochen@example.com", "苏州", "example.com/shen"),
  education: (
    period: date-span("2019.09", "2023.06"),
    school: "吴郡学院",
    location: "苏州",
    degree: "公共事业管理 · 本科",
    notes: ("主修行政管理、活动筹办与档案实务", "校学生会办公室干事，负责会议纪要与物资登记"),
  ),
  experience: (
    (
      period: date-span("2023.08", "至今"),
      title: "行政与活动协调",
      org: "和风社区服务中心",
      location: "苏州",
      bullets: (
        [统筹社区季度会议与年度开放日的场地预约、通知发布与签到物资],
        [维护志愿者名册与值班表，按岗位汇总服务时长并形成月度统计],
        [整理活动档案与票据，按年度目录归档备查],
      ),
    ),
    (
      period: date-span("2022.07", "2023.06"),
      title: "活动执行实习生",
      org: "清禾文化工作室",
      location: "杭州",
      bullets: (
        [协助完成两场市集活动的摊位编排、指引牌制作与现场答疑],
        [负责供应商联系与物料到货核对，记录异常并跟进处理],
      ),
    ),
  ),
  projects: (
    (
      period: "2024.06",
      title: "邻里节服务动线梳理",
      org: "内部专项",
      bullets: ([重绘签到、咨询、休息三区动线与指引标识，减少高峰期排队拥堵]),
    ),
  ),
  skills: (
    ("办公", "Word、Excel、PPT、飞书多维表格；文档排版与台账管理"),
    ("语言", "普通话二级乙等；英语 CET-4"),
  ),
  awards: ("社区年度服务标兵（2024）", "校级优秀学生干部（2022）"),
)

#let CV-EN = (
  name: "Shen Ruochen",
  role: "Administration & Event Coordination",
  contacts: ("+86 138-0000-3333", "shen.ruochen@example.com", "Suzhou", "example.com/shen"),
  education: (
    period: date-span("Sep 2019", "Jun 2023"),
    school: "Wujun College",
    location: "Suzhou",
    degree: "B.A. in Public Administration",
    notes: ("Coursework in administration, event planning and records management", "Student union office: minutes and asset registers"),
  ),
  experience: (
    (
      period: date-span("Aug 2023", "Present"),
      title: "Administration & Event Coordinator",
      org: "Hefeng Community Service Center",
      location: "Suzhou",
      bullets: (
        [Coordinated venue booking, notices and check-in supplies for quarterly meetings and the annual open day],
        [Maintained the volunteer roster and shift schedule; compiled monthly service-hour summaries],
        [Organised event archives and receipts by annual catalogue],
      ),
    ),
    (
      period: date-span("Jul 2022", "Jun 2023"),
      title: "Event Execution Intern",
      org: "Qinghe Culture Studio",
      location: "Hangzhou",
      bullets: (
        [Supported stall layout, signage and on-site enquiries for two community markets],
        [Liaised with suppliers, checked deliveries and logged exceptions],
      ),
    ),
  ),
  projects: (
    (
      period: "Jun 2024",
      title: "Neighbourhood Festival Wayfinding",
      org: "Internal",
      bullets: ([Redrew check-in, information and rest zones to reduce peak-time queuing]),
    ),
  ),
  skills: (
    ("Office", "Word, Excel, PowerPoint, Feishu Base; documentation and record keeping"),
    ("Languages", "Mandarin Level 2-B; CET-4 English"),
  ),
  awards: ("Community Service Award (2024)", "Outstanding Student Leader (2022)"),
)

#let CV = if LANG == "en" { CV-EN } else { CV-ZH }

// ---------- 组件 ----------
// 章节标题：字距拉开 + 通栏细线（smallcaps 的中文等价处理）
#let section-heading(title) = block(width: 100%, above: 0.9em, below: 0.5em)[
  #text(font: name-font, size: 11pt, fill: ACCENT, tracking: 0.16em, title)
  #v(2pt)
  #line(length: 100%, stroke: 0.9pt)
]

#let bullet-list(items) = {
  let xs = if type(items) == array { items } else { (items,) }
  set list(marker: text(fill: ACCENT)[•], body-indent: 0.75em, spacing: 6pt)
  for x in xs [ - #x ]
}

#let entry-block(period, title, org, location, bullets) = [
  #two-by-two(strong(title), period, emph(org), emph(location))
  #bullet-list(bullets)
  #v(9pt)
]

// ---------- 页面 ----------
#set document(title: CV.name + " · " + CV.role, author: CV.name)
#set text(lang: "zh", region: "CN") // 全局默认；下方按 LANG 覆盖
#set text(
  font: body-font, size: 10pt,
  lang: LANG, region: if LANG == "zh" { "CN" } else { "US" },
  ligatures: false, // ATS 友好：关闭连字，避免文本提取误读
)
#set page(paper: "a4", margin: 0.5in)
#show link: underline
#show link: set text(fill: ACCENT)
#set par(justify: true, leading: 0.65em, spacing: 0.55em) // 实测约 1.40 倍行距

// 姓名与联系方式
#show heading.where(level: 1): it => [
  #set align(left)
  #set text(font: name-font, size: 20pt, fill: ACCENT)
  #pad(it.body)
]
#heading(level: 1)[#CV.name]
#pad(top: 0.2em)[
  #text(size: 9.2pt, CV.contacts.join("  |  "))
]
#v(8pt)

// 教育
#section-heading[#L.education]
#two-by-two(strong(CV.education.school), CV.education.period,
  emph(CV.education.degree), emph(CV.education.location))
#bullet-list(CV.education.notes)
#v(8pt)

// 工作经历
#section-heading[#L.experience]
#for e in CV.experience [
  #entry-block(e.period, e.title, e.org, e.location, e.bullets)
]

// 项目经历
#section-heading[#L.projects]
#for p in CV.projects [
  #one-by-two(strong(p.title) + [#h(6pt) #emph(p.org)], p.period)
  #bullet-list(p.bullets)
  #v(6pt)
]

// 技能与荣誉
#section-heading[#L.skills]
#for (group, detail) in CV.skills [
  #one-by-two(strong(group), detail)
  #v(5pt)
]
#v(5pt)

#section-heading[#L.awards]
#bullet-list(CV.awards)
