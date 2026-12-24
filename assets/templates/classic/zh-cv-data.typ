// ============================================================
// 个人自用版（本地字族）：本模板使用需授权的桌面字体族名，可能不适用于商用。
// 可能商用、或全新部署且本机未装对应方正字族时，请使用顶层 assets/templates/ 中的同名模板（思源字族，SIL OFL 1.1）；选版按 SKILL.md 工作流第 0 步。
// ============================================================
// 中文简历模板 · 数据驱动双栏（方正字族版，A4）· Typst 0.15
// 与顶层思源版同构：组件、主题、示例一致，仅字族映射不同。
// 字体：方正小标宋（姓名）/ 兰亭黑 R（正文）/ 兰亭黑 M（职位与章节名）/ 兰亭黑 DB（强调与条目名）；
//   方正各体 weight 均 400，强调一律换字族，禁止 text(weight:"bold")；拉丁字母由 Times New Roman 接管。
// 本机需安装：FZXiaoBiaoSong-B05 / FZLanTingHeiS-R-GB / FZLanTingHeiS-M-GB / FZLanTingHeiS-DB-GB
// 骨架：一份 CV 字典 + 一份章节编排清单 + 一套主题，左主右辅双栏；字段校验、多主题、中英双语
// 思想来源：数据字典与主题 token、WCAG 对比度守卫与字段校验（altacv）、
//   章节清单决定归属（grotesk-cv）、缺键报错的主题 helper（impressive-impression）；代码独立编写。
// 用法：改 LANG / THEME / LAYOUT / CV；或 #import 本文件后调用 #cv-doc(另一份 CV)。
// 编译：typst compile zh-cv-data.typ
// ============================================================

#let FONTSET = "founder" // 供 typst_lint.py 按 founder 分支校验

#let LANG = "zh" // "zh" 或 "en"
// 七主题注册表：与 timeline / sidebar 共用同一组命名，色值取自 golixp 原库主题（思想参考，代码独立）
#let THEME = "teal" // teal / ivory / clay / pine / graphite / print / bloom
#let COL-RATIO = (62%, 38%)
// 章节归属清单：按 id 取 CV.sections，注释掉即隐藏，顺序即展示顺序
#let LAYOUT = (
  left: ("summary", "experience", "projects"),
  right: ("contact", "skills", "education", "awards"),
)

// ---------- 主题注册表与 helper（缺键即 panic） ----------
#let THEMES = (
  "teal": (
    name: "墨青", accent: rgb("#08665f"), ink: rgb("#263640"),
    wash: rgb("#eef5f4"), rule: rgb("#cbd8d6"), header-bg: rgb("#f2f8f7"),
  ),
  "ivory": (
    name: "象牙白", accent: rgb("#141413"), ink: rgb("#30302e"),
    wash: rgb("#faf9f5"), rule: rgb("#dedcd1"), header-bg: rgb("#faf9f5"),
  ),
  "clay": (
    name: "陶土", accent: rgb("#ad5034"), ink: rgb("#30302e"),
    wash: rgb("#f0eee6"), rule: rgb("#dedcd1"), header-bg: rgb("#faf5ef"),
  ),
  "pine": (
    name: "松绿", accent: rgb("#13743b"), ink: rgb("#303942"),
    wash: rgb("#eef4f0"), rule: rgb("#cbd3d9"), header-bg: rgb("#f2f8f4"),
  ),
  "graphite": (
    name: "石墨", accent: rgb("#1a1a1a"), ink: rgb("#262626"),
    wash: rgb("#f3f3f3"), rule: rgb("#dedede"), header-bg: rgb("#f7f7f7"),
  ),
  "print": (
    name: "黑白打印", accent: rgb("#000000"), ink: rgb("#000000"),
    wash: rgb("#ffffff"), rule: rgb("#888888"), header-bg: rgb("#ffffff"),
  ),
  "bloom": (
    name: "花信", accent: rgb("#1b65ee"), ink: rgb("#30353c"),
    wash: rgb("#eef3fc"), rule: rgb("#ccd8ea"), header-bg: rgb("#f4f8fe"),
  ),
)
#let th(cfg, key) = {
  assert(key in cfg, message: "主题缺少键：" + key)
  cfg.at(key)
}
#let T = THEMES.at(THEME)

// WCAG 对比度守卫：从正文色推导满足 AA 4.5:1 的最浅次级色（altacv 思想，独立实现）
#let _contrast(c) = {
  let (r, g, b) = rgb(c).components(alpha: false).map(v => {
    let x = v / 100%
    if x <= 0.04045 { x / 12.92 } else { calc.pow((x + 0.055) / 1.055, 2.4) }
  })
  1.05 / (0.2126 * r + 0.7152 * g + 0.0722 * b + 0.05)
}
#let readable-muted(ink) = {
  let shades = range(45, -1, step: -1).map(p => ink.lighten(p * 1%))
  shades.filter(c => _contrast(c) >= 4.5).at(0, default: ink)
}

#let MUTED = readable-muted(T.ink)

// ---------- 字族 ----------
#let F-WEST = (name: "Times New Roman", covers: "latin-in-cjk")
#let FZ-LT-R = "FZLanTingHeiS-R-GB"
#let FZ-LT-M = "FZLanTingHeiS-M-GB"
#let FZ-LT-DB = "FZLanTingHeiS-DB-GB"
#let name-font = (F-WEST, "FZXiaoBiaoSong-B05")
#let body-font = (F-WEST, FZ-LT-R)
#let medium-font = (F-WEST, FZ-LT-M)
#let emph-font = (F-WEST, FZ-LT-DB)
#let strong-ink(body) = text(font: emph-font, fill: T.ink, body)
#let accent-ink(body) = text(font: medium-font, fill: T.accent, body)

// ---------- 标签字典 ----------
#let LABELS = (
  "zh": (contact: "联系方式", summary: "个人概述", experience: "工作经历",
    projects: "项目实践", skills: "专业技能", education: "教育背景", awards: "荣誉证书"),
  "en": (contact: "Contact", summary: "Profile", experience: "Experience",
    projects: "Projects", skills: "Skills", education: "Education", awards: "Awards"),
)
#let L = LABELS.at(LANG)

// ---------- 示例数据（中性虚构，独立编写；可整体替换为你的简历） ----------
#let CV-ZH = (
  basics: (
    name: "许清和",
    role: "产品运营 / 用户研究",
    contacts: ("138-0000-2222", "xu.qinghe@example.com", "南京", "example.com/xu"),
  ),
  sections: (
    (
      id: "summary", title: L.summary,
      body: [四年的数字产品运营与用户访谈经验，熟悉从需求收集、原型验证到上线复盘的完整链路。
        习惯用可核对的记录支撑判断，兼顾用户理解与业务约束。],
    ),
    (
      id: "experience", title: L.experience,
      items: (
        (
          period: "2023.02 – 至今", title: "产品运营", org: "云舟软件 · 协作产品线",
          items: (
            [主持 30 余场用户访谈与 4 轮可用性测试，整理需求清单并按影响面排期],
            [重写新用户引导流程，完成埋点口径统一与两周数据复核],
            [与研发、设计共同维护迭代复盘模板，缩短跨团队对齐成本],
          ),
        ),
        (
          period: "2021.07 – 2023.01", title: "用户研究助理", org: "拾光咨询",
          items: (
            [参与问卷设计与样本清洗，输出三份行业用户画像报告],
            [负责访谈录音转写、编码与纪要归档，建立可检索的资料库],
          ),
        ),
      ),
    ),
    (
      id: "projects", title: L.projects,
      items: (
        (
          period: "2024.05", title: "无障碍表单改版", org: "内部专项",
          items: ([对照无障碍清单逐项核查标签、焦点顺序与错误提示，形成可复用的验收表]),
        ),
      ),
    ),
    (
      id: "skills", title: L.skills,
      groups: (
        ("研究", ("用户访谈", "问卷设计", "可用性测试", "数据清洗")),
        ("协作", ("需求拆解", "原型评审", "复盘文档", "台账管理")),
      ),
    ),
    (
      id: "education", title: L.education,
      items: (
        (
          period: "2017.09 – 2021.06", title: "信息管理与信息系统 · 本科", org: "南麓大学",
          items: ([主修人机交互、数据库原理与市场调研]),
        ),
      ),
    ),
    (
      id: "awards", title: L.awards,
      items: ("年度协作之星（2024）", "校级优秀毕业生（2021）"),
    ),
  ),
)

#let CV-EN = (
  basics: (
    name: "Xu Qinghe",
    role: "Product Operations / User Research",
    contacts: ("+86 138-0000-2222", "xu.qinghe@example.com", "Nanjing", "example.com/xu"),
  ),
  sections: (
    (
      id: "summary", title: L.summary,
      body: [Product operations professional with four years in user interviews, discovery and launch reviews.
        Grounds decisions in verifiable records while balancing user needs and delivery constraints.],
    ),
    (
      id: "experience", title: L.experience,
      items: (
        (
          period: "Feb 2023 – Present", title: "Product Operations", org: "Yunzhou Software · Collaboration",
          items: (
            [Ran 30+ user interviews and four usability rounds, prioritising requests by impact],
            [Rewrote onboarding and unified event definitions with a two-week verification window],
            [Co-authored the sprint review template with engineering and design],
          ),
        ),
        (
          period: "Jul 2021 – Jan 2023", title: "Research Assistant", org: "Shiguang Advisory",
          items: (
            [Designed surveys and cleaned samples for three industry persona reports],
            [Transcribed, coded and archived interviews into a searchable repository],
          ),
        ),
      ),
    ),
    (
      id: "projects", title: L.projects,
      items: (
        (
          period: "May 2024", title: "Accessible Forms Redesign", org: "Internal initiative",
          items: ([Audited labels, focus order and error messages; produced a reusable acceptance sheet]),
        ),
      ),
    ),
    (
      id: "skills", title: L.skills,
      groups: (
        ("Research", ("User interviews", "Survey design", "Usability testing", "Data cleaning")),
        ("Collaboration", ("Scoping", "Design reviews", "Retrospectives", "Documentation")),
      ),
    ),
    (
      id: "education", title: L.education,
      items: (
        (
          period: "Sep 2017 – Jun 2022", title: "B.Mgt in Information Systems", org: "Nanlu University",
          items: ([Coursework in HCI, databases and market research]),
        ),
      ),
    ),
    (
      id: "awards", title: L.awards,
      items: ("Collaboration Award (2024)", "Outstanding Graduate (2021)"),
    ),
  ),
)

#let CV = if LANG == "en" { CV-EN } else { CV-ZH }

// ---------- 字段校验（altacv 思想：拼错早报错） ----------
#let validate(cv) = {
  assert(type(cv) == dictionary, message: "CV 需为字典")
  assert("basics" in cv and "name" in cv.basics, message: "CV.basics 缺少 name")
  assert("sections" in cv and type(cv.sections) == array, message: "CV.sections 需为数组")
  let ids = cv.sections.map(s => {
    assert("id" in s and "title" in s, message: "每个章节需含 id 与 title")
    s.id
  })
  assert(ids.len() == ids.dedup().len(), message: "章节 id 重复")
  let allowed = ids + ("contact",) // contact 由 basics.contacts 渲染
  for (_, group) in LAYOUT.pairs() {
    for id in group {
      assert(id in allowed, message: "LAYOUT 引用了不存在的章节 id：" + id)
    }
  }
  cv
}

// ---------- 组件 ----------
#let sec-title(title) = block(width: 100%, above: 0.9em, below: 0.5em)[
  #accent-ink[#title]
  #line(length: 100%, stroke: 0.7pt + T.rule)
]

#let bullets(items) = {
  let list-items = if type(items) == array { items } else { (items,) }
  set list(marker: text(fill: T.accent, size: 7.5pt)[▪], body-indent: 0.75em, spacing: 6pt)
  for it in list-items [ - #it ]
}

// 每种章节渲染器只依赖数据字段，与所属栏无关
#let render-section(s) = {
  if s.id == "summary" [
    #set par(justify: true)
    #s.body
  ] else if s.id == "skills" [
    #for (group, items) in s.groups [
      #block(above: 0.35em, below: 0.5em)[
        #text(font: emph-font, size: 9.4pt, fill: T.ink, group)
        #v(3pt)
        // 标签用两列网格，续行各自对齐到列首，不用点分隔长串
        #grid(columns: (1fr, 1fr), row-gutter: 4pt, column-gutter: 6pt,
          ..items.map(it => text(size: 9pt, fill: MUTED, it)))
      ]
    ]
  ] else if "items" in s and s.items.len() > 0 and type(s.items.first()) == str [
    #set list(marker: text(fill: T.accent, size: 7.5pt)[▪], body-indent: 0.75em, spacing: 6pt)
    #for it in s.items [ - #it ]
  ] else if "items" in s [
    #for e in s.items [
      #block(above: 0.85em, below: 0.5em, breakable: true)[
        // 标题单独占一行：去掉 org 挤压，避免「本科」被拆成两行；org 另起一行放在日期左侧
        #strong-ink[#e.title]
        #grid(columns: (1fr, auto), align: left + top, column-gutter: 0.6em)[
          #if "org" in e [
            #text(size: 9pt, fill: MUTED)[#e.org]
          ]
        ][
          #text(size: 8.8pt, fill: MUTED, number-width: "tabular", e.period)
        ]
        #bullets(e.items)
      ]
    ]
  ]
}

// ---------- 可复用主函数：#import 后传入另一份 CV 即可复用版式 ----------
#let cv-doc(cv, theme: T, ratio: COL-RATIO, lang: LANG) = {
  let data = validate(cv)
  let b = data.basics
  set document(title: b.name + " · " + b.role, author: b.name, description: b.name + " 的简历（" + b.role + "）", keywords: ("简历", b.role)) // PDF 属性栏；author 按实际作者 / 偏好称呼填（SKILL.md 0.5 步）
  set text(lang: "zh", region: "CN") // 默认；下方按 lang 覆盖
  set page(paper: "a4", margin: (x: 1.9cm, top: 1.8cm, bottom: 1.8cm), fill: rgb("#ffffff"))
  set text(font: body-font, size: 9.8pt, fill: theme.ink,
    lang: lang, region: if lang == "zh" { "CN" } else { "US" })
  set par(leading: 0.65em, spacing: 0.55em, justify: false) // 实测约 1.40 倍行距

  let by-id = data.sections.map(s => (s.id, s)).to-dict()
  let render-group(group) = {
    for id in group [
      #if id == "contact" [
        #sec-title[#L.contact]
        #for c in b.contacts [
          #box(width: 100%, text(size: 9pt, fill: MUTED, c))
          #v(3pt)
        ]
      ] else if id in by-id [
        #sec-title[#(by-id.at(id).title)]
        #render-section(by-id.at(id))
      ]
    ]
  }

  // 返回值：页头通栏 + 按章节清单分栏（两栏自然流式，条目增减无需重新配平）
  [
    #block(width: 100%, fill: th(theme, "header-bg"), inset: (x: 14pt, y: 12pt), below: 12pt)[
      #text(font: name-font, size: 22pt, fill: theme.ink, b.name)
      #v(2pt)
      #accent-ink[#b.role]
      #v(6pt)
      #text(size: 9pt, fill: MUTED, b.contacts.join(text(fill: th(theme, "rule"))[" | "]))
    ]
    #grid(
      columns: ratio, column-gutter: 18pt, align: top,
      render-group(LAYOUT.left),
      render-group(LAYOUT.right),
    )
  ]
}

#cv-doc(CV)
