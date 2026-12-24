// ============================================================
// 思源版（可商用）：本目录为顶层思源字族模板，与 classic/ 方正版自用并存，勿互相覆盖；选版按 SKILL.md 工作流第 0 步。
// 字体策略：只用 Source Han Sans（黑体单一字族，本机真实字重齐全），靠字重分层；本模板不用宋体/衬线族。
// 字族降级：本模板为黑体单族，原 FZ 兰亭黑位 → Source Han Sans 按字重分层（纤黑 EL→light、准黑 M→regular、中黑 DB→medium）；
//   不涉及宋体/楷体/仿宋位，也无衬线族。
//   思源无楷体/仿宋/小标宋/兰亭黑字族，统一用宋体常规或黑体字重替代，
//   绝不伪造思源楷体/仿宋族名，也不混入 SimSun / SimHei 等系统字体。
// 字号：@preview/pointless-size:0.1.2 的 zh(n)，版本不变。
// assets/templates/classic/ 是个人自用版（本地字族，可能不适用于商用）；本目录为可商用版。
// ============================================================
// 瑞士国际主义 · 16:9 幻灯片模板（960 × 540 pt）· Typst 0.15
// 风格来源：guizang-ppt-skill references/themes-swiss.md（4 套单锚点色板）
//   + references/swiss-layout-lock.md（S01/S07/S08/S10/S11/S12/S19/S21 版式）
//   + huashu-design 排印推理（字号音阶 / 网格 / 打磨环）
//
// 瑞士风六条硬规则（本模板全程遵守）：
//   1. 一份 deck 只用一套主题、一种高亮色；灰阶跨主题不变；
//   2. 强调色只做纯色块、细线、方点，不加阴影 / 圆角 / 渐变 / 半透明；
//   3. 中文大标题左对齐，kicker 永远在标题上方，不左右并排；
//   4. 越大越细、越小越粗：大字 Light、正文 Regular、小标签 Medium；
//   5. 所有元素吸附 16 列栅格与 8 pt 间距，标题与正文共用同一条左边线；
//   6. 正文不小于 12.5 pt，角标不小于 10 pt，不靠缩字解决拥挤。
//
// 思源版：本目录模板只用思源字族，classic/ 同名模板为自用本地字族版。
//   "source"  思源黑体（Source Han Sans，SIL OFL 1.1 开源可商用）——全新部署且无方正字体时用；
//   瑞士风属现代风，只用一族黑体：思源分支统一 Source Han Sans，
//   层级靠字重（纤黑→Light、正文→Regular、标签→Medium），不用 Bold/Heavy 堆叠；
//   无 SimSun / SimHei / Arial，无衬线之外的混搭。
//
// 编译：typst compile zh-swiss-slides.typ
// ============================================================

#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验

// 思源族名候选列表（区域子集族名带 SC / CN 后缀，合装版不带）；
// Noto Sans SC 与思源同源但族名不同，不写进列表、不会被当作思源使用。
#let S-SANS = ("Source Han Sans",) // 本机实测唯一真实族名，含 100/300/350/400/500/700/900 字重

#let SRC-LT-EL =  S-SANS   // 纤黑（大字 / 巨型数字）
#let SRC-LT-R  =  S-SANS    // 兰亭黑（正文 / 说明）
#let SRC-LT-M  =  S-SANS    // 准黑（中标题 / 标签）
#let SRC-LT-DB =  S-SANS   // 中黑（角标 / 小强调）
#let W-EL =  "light"    // 越大越细：纤黑位用 Light
#let W-M  =  "regular"  // 准黑位用 Regular（避免小字全 Medium）
#let W-DB =  "medium"   // 中黑位用 Medium（不用 Bold 堆叠）
#let F-RAW = ("DejaVu Sans Mono", "Consolas", "Source Han Sans") // 等宽优先，中文回退真实思源黑体

#show raw: set text(font: F-RAW) // 代码块统一等宽候选，不混中文字体

// ---------- 瑞士主题色板（单一锚点色；灰阶四套共用） ----------
#let SWISS-THEMES = (
  "ikb": (
    name: "克莱因蓝",
    accent: rgb("#002FA7"), accent-ink: rgb("#002FA7"),
    accent-display: rgb("#002FA7"), accent-on: rgb("#ffffff"),
  ),
  "lemon": (
    name: "柠檬黄",
    accent: rgb("#FFD500"), accent-ink: rgb("#7a5f00"),
    accent-display: rgb("#7a5f00"), accent-on: rgb("#0a0a0a"),
  ),
  "lemon-green": (
    name: "柠檬绿",
    accent: rgb("#C5E803"), accent-ink: rgb("#4a6400"),
    accent-display: rgb("#4a6400"), accent-on: rgb("#0a0a0a"),
  ),
  "safety-orange": (
    name: "安全橙",
    accent: rgb("#FF6B35"), accent-ink: rgb("#c2410c"),
    accent-display: rgb("#c2410c"), accent-on: rgb("#ffffff"),
  ),
)

// ============================================================
// 一 deck 一主题：改这里切换色板，不要在页面里写 hex
// ============================================================
#let THEME = "ikb"
#let P = SWISS-THEMES.at(THEME)
#let T = (
  paper: rgb("#fafaf8"), ink: rgb("#0a0a0a"),
  grey1: rgb("#f0f0ee"), grey2: rgb("#d4d4d2"), grey3: rgb("#737373"),
  name: P.name, accent: P.accent, accent-ink: P.accent-ink,
  accent-display: P.accent-display, accent-on: P.accent-on,
)

// ---------- 全局默认 ----------
#set document(title: "网格，是看不见的秩序 · Swiss Slides", author: "typst-writing", description: "瑞士国际主义风幻灯片模板", keywords: ("幻灯片", "瑞士网格", "Typst"))
#set text(lang: "zh", region: "CN", font: SRC-LT-R, size: 12.5pt, fill: T.ink)
#set par(justify: false, leading: 0.72em, spacing: 0.8em, first-line-indent: 0em)

#show strong: set text(font: SRC-LT-DB, weight: W-DB)
#show emph: set text(font: SRC-LT-DB, weight: W-DB)

// ---------- 版式组件 ----------

// 单页外壳：960 × 540 pt，零边距，纸白底
#let slide(body) = page(width: 960pt, height: 540pt, margin: 0pt, fill: T.paper)[
  #set text(lang: "zh", region: "CN", font: SRC-LT-R, size: 12.5pt, fill: T.ink)
  #set par(justify: false, leading: 0.72em, spacing: 0.8em, first-line-indent: 0em)
  #body
]

// 顶部 chrome：左 kicker（强调色小字） / 右栏目编号
#let chrome(left, right) = grid(
  columns: (1fr, auto),
  text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.accent-ink, tracking: 0.14em)[#left],
  text(font: SRC-LT-M, weight: W-M, size: 9.5pt, fill: T.grey3, tracking: 0.1em)[#right],
)

// 底部 chrome：发丝线 + 方点 + 栏目 + 页码
#let footer-chrome() = context {
  let cur = counter(page).get().first()
  let total = counter(page).final().first()
  [
    #line(length: 100%, stroke: 0.5pt + T.grey2)
    #v(7pt)
    #grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      [#box(width: 5.5pt, height: 5.5pt, fill: T.accent, baseline: 0.6pt)#h(6pt)#text(font: SRC-LT-DB, weight: W-DB, size: 9.5pt, fill: T.ink, tracking: 0.1em)[版面设计专题 · SWISS GRID]],
      [#text(font: SRC-LT-M, weight: W-M, size: 9.5pt, fill: T.grey3, tracking: 0.1em)[#numbering("01", cur) / #numbering("01", total)]],
    )
  ]
}

// 正文页骨架：chrome → 标题 → 发丝线 → 内容 → 页脚
#let deck-slide(kicker, title, no, body) = slide[
  #pad(x: 48pt, top: 30pt, bottom: 26pt)[
    #block(width: 100%, height: 100%)[
      #grid(
        rows: (auto, 1fr, auto),
        row-gutter: 0pt,
        [
          #chrome(kicker, no)
          #v(10pt)
          #text(font: SRC-LT-EL, weight: W-EL, size: 40pt, fill: T.ink, tracking: -0.01em)[#title]
          #v(14pt)
          #line(length: 100%, stroke: 0.5pt + T.grey2)
          #v(22pt)
        ],
        body,
        footer-chrome(),
      )
    ]
  ]
]

// 小标签 + 强调色方点
#let tag(label) = [
  #box(width: 6pt, height: 6pt, fill: T.accent, baseline: 0.6pt)#h(6pt)#text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.accent-ink, tracking: 0.12em)[#label]
]

// ============================================================
// S01 · Index Cover · 封面
// ============================================================
#slide[
  #pad(x: 48pt, top: 32pt, bottom: 28pt)[
    #block(width: 100%, height: 100%)[
      #grid(
        rows: (auto, 1fr, auto),
        row-gutter: 0pt,
        chrome("COVER · 01", "SWISS GRID — 2026"),
        grid(
          columns: (0.8fr, 1.5fr),
          column-gutter: 36pt,
          align: horizon,
          [
            #text(font: SRC-LT-EL, weight: W-EL, size: 172pt, fill: T.accent-display, tracking: -0.06em)[01]
            #v(-6pt)
            #line(length: 44pt, stroke: 3pt + T.accent)
            #v(12pt)
            #text(font: SRC-LT-DB, weight: W-DB, size: 10.5pt, fill: T.grey3, tracking: 0.14em)[TYPOGRAPHIC STUDY · 第 12 期]
          ],
          [
            #text(font: SRC-LT-DB, weight: W-DB, size: 10.5pt, fill: T.accent-ink, tracking: 0.14em)[INTERNATIONAL TYPOGRAPHIC STYLE · 中文排版]
            #v(18pt)
            #text(font: SRC-LT-EL, weight: W-EL, size: 60pt, fill: T.ink, tracking: -0.01em)[网格，#linebreak()看不见的秩序]
            #v(20pt)
            #block(width: 94%)[#set par(leading: 0.8em); #text(font: SRC-LT-R, size: 14pt, fill: T.grey3)[一套给中文长文与演示文稿的瑞士方法：#linebreak()单一锚点色、十六列栅格、越大越细的字重，以及克制的留白。]]
          ],
        ),
        [
          #line(length: 100%, stroke: 0.5pt + T.grey2)
          #v(10pt)
          #grid(
            columns: (1fr, 1fr, 1fr),
            column-gutter: 24pt,
            [#text(font: SRC-LT-DB, weight: W-DB, size: 9.5pt, fill: T.grey3, tracking: 0.1em)[主题]#v(2pt)#text(font: SRC-LT-M, weight: W-M, size: 10.5pt)[网格系统与版式克制]],
            [#text(font: SRC-LT-DB, weight: W-DB, size: 9.5pt, fill: T.grey3, tracking: 0.1em)[字体]#v(2pt)#text(font: SRC-LT-M, weight: W-M, size: 10.5pt)[思源黑体 SC]],
            [#text(font: SRC-LT-DB, weight: W-DB, size: 9.5pt, fill: T.grey3, tracking: 0.1em)[日期]#v(2pt)#text(font: SRC-LT-M, weight: W-M, size: 10.5pt)[2026.12]],
          )
        ],
      )
    ]
  ]
]

// ============================================================
// S12 · Manifesto + Ink Banner · 宣言页
// ============================================================
#slide[
  #block(width: 100%, height: 100%)[
    #grid(
      rows: (1fr, 126pt),
      row-gutter: 0pt,
      pad(x: 48pt, top: 32pt, bottom: 18pt)[
        #block(width: 100%, height: 100%)[
          #grid(
            rows: (auto, 1fr, auto),
            row-gutter: 0pt,
            chrome("MANIFESTO · 02", "WHY GRID"),
            align(horizon)[
              #text(font: SRC-LT-EL, weight: W-EL, size: 56pt, fill: T.ink, tracking: -0.01em)[好版面不靠装饰，#linebreak()靠对齐、比例与#text(fill: T.accent-display)[留白]。]
              #v(26pt)
              #grid(
                columns: (auto, 1fr),
                column-gutter: 16pt,
                align: horizon,
                rect(width: 34pt, height: 3pt, fill: T.accent),
                text(font: SRC-LT-M, weight: W-M, size: 13pt, fill: T.grey3, tracking: 0.02em)[留白不是空白，是把注意力还给主角；克制不是单调，是只在该用力的地方用力。],
              )
            ],
            [],
          )
        ]
      ],
      // 底部通栏 ink 条
      block(width: 100%, height: 126pt, fill: T.ink, inset: (x: 48pt, y: 0pt))[
        #align(horizon)[
          #grid(
            columns: (auto, 1fr, auto),
            column-gutter: 18pt,
            box(width: 10pt, height: 10pt, fill: T.accent),
            text(font: SRC-LT-M, weight: W-M, size: 19pt, fill: T.paper, tracking: 0.02em)[先让内容找到形状，再让形状服务内容。],
            text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.grey2, tracking: 0.12em)[版式设计第一原则],
          )
        ]
      ],
    )
  ]
]

// ============================================================
// S19 · Four Cards · 四条硬规则
// ============================================================
#let principle(no, title, desc) = [
  #text(font: SRC-LT-EL, weight: W-EL, size: 46pt, fill: T.grey2, tracking: -0.04em)[#no]
  #v(6pt)
  #line(length: 100%, stroke: 0.5pt + T.grey2)
  #v(12pt)
  #text(font: SRC-LT-M, weight: W-M, size: 16pt, fill: T.ink, tracking: 0.01em)[#title]
  #v(9pt)
  #block(width: 100%)[#set par(leading: 0.78em); #text(font: SRC-LT-R, size: 12.5pt, fill: T.grey3)[#desc]]
]

#deck-slide("PRINCIPLES · 03", "四条硬规则", "03 / 08")[
  #block(width: 100%, height: 100%)[
    #grid(
      rows: (auto, 1fr, auto),
      row-gutter: 0pt,
      [
        #line(length: 100%, stroke: 2.5pt + T.accent)
        #v(18pt)
      ],
      [
        #grid(
          columns: (1fr, 1fr, 1fr, 1fr),
          column-gutter: 22pt,
          align: top,
          principle("01", "单一锚点色", [一份演示只用一种高亮色。色块、细线、方点与数字都从同一支锚点色出发，灰阶保持不变。]),
          principle("02", "十六列栅格", [所有元素吸附十六列栅格与八点间距阶梯，列间距十六点；标题、正文、页脚共用同一条左边线。]),
          principle("03", "越大越细", [大字用兰亭纤黑，正文用兰亭黑，小标签用兰亭中黑。字号越大字重越轻，层级靠比例不靠加粗。]),
          principle("04", "直角纯色", [拒绝渐变、圆角、投影与半透明。强调色只做色块与锚点，正文里的强调交给字重和位置。]),
        )
        #v(18pt)
        #block(width: 100%, fill: T.grey1, inset: (x: 18pt, y: 13pt))[
          #text(font: SRC-LT-R, size: 12pt, fill: T.grey3)[反例自查：把任意一页眯眼看，先跳出来的必须是主要内容；不会变差的装饰，删掉。]
        ]
      ],
      [],
    )
  ]
]

// ============================================================
// S21 · Tech Spec Sheet · 三个数字
// ============================================================
#let kpi(num, unit, label, note) = [
  #line(length: 100%, stroke: 2.5pt + T.accent)
  #v(14pt)
  #text(font: SRC-LT-EL, weight: W-EL, size: 82pt, fill: T.ink, tracking: -0.04em)[#num]
  #h(4pt)
  #text(font: SRC-LT-M, weight: W-M, size: 15pt, fill: T.grey3, tracking: 0pt)[#unit]
  #v(4pt)
  #text(font: SRC-LT-M, weight: W-M, size: 15.5pt, fill: T.ink)[#label]
  #v(8pt)
  #block(width: 100%)[#set par(leading: 0.78em); #text(font: SRC-LT-R, size: 12.5pt, fill: T.grey3)[#note]]
]

#deck-slide("SPEC SHEET · 04", "三个数字，撑起一套网格", "04 / 08")[
  #block(width: 100%, height: 100%)[
    #grid(
      rows: (auto, 1fr, auto),
      row-gutter: 0pt,
      [
        #grid(
          columns: (1fr, 1fr, 1fr),
          column-gutter: 24pt,
          align: top,
          kpi("16", "列", "栅格列数", [从封面到收束页统一用十六列栅格定位；正文跨十到十二列，图注贴列边，不凭感觉居中。]),
          kpi("8", "pt", "间距阶梯", [段间、栏间、卡片内边距全部取八的倍数：8 / 16 / 24 / 32 / 48，所有留白都能被解释。]),
          kpi("1.25", "倍", "字号音阶", [从正文字号乘固定比例向上推：12.5 → 16 → 20 → 25 → 40 → 60，超过五档就会失序。]),
        )
        #v(24pt)
        #block(width: 100%, height: 64pt, fill: T.accent, inset: (x: 22pt, y: 0pt))[
          #align(horizon)[
            #grid(
              columns: (1fr, auto),
              column-gutter: 18pt,
              text(font: SRC-LT-DB, weight: W-DB, size: 12.5pt, fill: T.accent-on)[投屏可读性下限：正文不小于 13.5 pt，图注不小于 12 pt，角标不小于 10 pt。],
              text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.accent-on, tracking: 0.12em)[8 PT BASELINE],
            )
          ]
        ]
      ],
      [],
      [],
    )
  ]
]

// ============================================================
// S08 · Duo Compare · 双轨对照
// ============================================================
#deck-slide("COMPARE · 05", "叙事，还是系统？", "05 / 08")[
  #block(width: 100%, height: 100%)[
    #grid(
      rows: (1fr, 14pt),
      row-gutter: 0pt,
      [
        #grid(
          columns: (1fr, 1fr),
          column-gutter: 22pt,
          block(width: 100%, height: 100%, fill: T.grey1, inset: (x: 24pt, y: 22pt))[
            #tag("MAGAZINE · 叙事")
            #v(14pt)
            #text(font: SRC-LT-EL, weight: W-EL, size: 28pt, fill: T.ink)[杂志风：让读者慢下来]
            #v(12pt)
            #grid(
              columns: (auto, 1fr),
              column-gutter: 10pt,
              row-gutter: 7pt,
              align: top,
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.accent-ink)[标题]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.ink)[衬线小标宋，允许换行成两行]],
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.accent-ink)[正文]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.ink)[书宋两端对齐，每行二十八到三十二字]],
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.accent-ink)[节奏]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.ink)[楷体导语、大引用、旁注与图注分工]],
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.accent-ink)[气质]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.ink)[暖纸底色、细线、一页只讲一个故事]],
            )
          ],
          block(width: 100%, height: 100%, fill: T.ink, inset: (x: 24pt, y: 22pt))[
            #box(width: 6pt, height: 6pt, fill: T.accent, baseline: 0.6pt)#h(6pt)#text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.paper, tracking: 0.12em)[SWISS · 系统]
            #v(14pt)
            #text(font: SRC-LT-EL, weight: W-EL, size: 28pt, fill: T.paper)[瑞士风：让信息站出来]
            #v(12pt)
            #grid(
              columns: (auto, 1fr),
              column-gutter: 10pt,
              row-gutter: 7pt,
              align: top,
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.grey2)[标题]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.paper)[兰亭纤黑左对齐，一行不超过八个字]],
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.grey2)[正文]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.paper)[兰亭黑左对齐，短行、分点、一句一意]],
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.grey2)[节奏]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.paper)[巨型数字、色块、十六列网格分区]],
              [#text(font: SRC-LT-DB, weight: W-DB, size: 12pt, fill: T.grey2)[气质]], [#text(font: SRC-LT-R, size: 12.5pt, fill: T.paper)[冷白底、单一锚点色、直角纯色]],
            )
          ],
        )
      ],
    )
  ]
]

// ============================================================
// S11 · Horizontal Timeline · 四步流程
// ============================================================
#let step(no, title, desc) = [
  #box(width: 10pt, height: 10pt, fill: T.accent)
  #v(8pt)
  #text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.grey3, tracking: 0.14em)[STEP #no]
  #v(6pt)
  #text(font: SRC-LT-M, weight: W-M, size: 17pt, fill: T.ink)[#title]
  #v(8pt)
  #block(width: 92%)[#set par(leading: 0.78em); #text(font: SRC-LT-R, size: 12.5pt, fill: T.grey3)[#desc]]
]

#deck-slide("WORKFLOW · 06", "从内容到版面，四步", "06 / 08")[
  #block(width: 100%, height: 100%)[
    #grid(
      rows: (auto, auto, 1fr),
      row-gutter: 0pt,
      [
        #line(length: 100%, stroke: 0.5pt + T.grey2)
        #v(26pt)
      ],
      [
        #grid(
          columns: (1fr, 1fr, 1fr, 1fr),
          column-gutter: 24pt,
          align: top,
          step("01", "读懂内容", [先判断内容类型、语言构成与读者场景：是长文阅读、数据汇报，还是发布会宣言。温度最后定。]),
          step("02", "定下骨架", [选一套主题与版式，只放标题、正文、图注三个层级；先把位置放对，再谈字体与颜色。]),
          step("03", "排印推理", [从正文出发乘比例推出标题字号，所有间距落在八点网格；标题左对齐，kicker 放上方。]),
          step("04", "校验打磨", [逐页看溢出、孤行与最小字号；挑最伤的三处先改，改完再看一遍，最后通读交付。]),
        )
      ],
      [
        #v(26pt)
        #block(width: 100%, fill: T.grey1, inset: (x: 18pt, y: 12pt))[
          #text(font: SRC-LT-R, size: 12pt, fill: T.grey3)[顺序不能反：先内容、再骨架、再排印，最后才是打磨。先选字体的人，通常要返工。]
        ]
      ],
    )
  ]
]

// ============================================================
// S07 · Horizontal Bar · 评审问题分布
// ============================================================
#let bar-row(label, value, l, r) = block(width: 100%, above: 0pt, below: 0pt)[
  #grid(
    columns: (1.25fr, 3fr, auto),
    column-gutter: 18pt,
    align: horizon,
    text(font: SRC-LT-M, weight: W-M, size: 14.5pt, fill: T.ink)[#label],
    grid(
      columns: (l, r),
      column-gutter: 0pt,
      block(width: 100%, height: 22pt, fill: T.accent),
      block(width: 100%, height: 22pt, fill: T.grey1),
    ),
    text(font: SRC-LT-DB, weight: W-DB, size: 14.5pt, fill: T.ink, tracking: 0.02em)[#value%],
  )
]

#deck-slide("AUDIT · 07", "评审最常出现的四类问题", "07 / 08")[
  #block(width: 100%, height: 100%)[
    #grid(
      rows: (1fr, auto),
      row-gutter: 0pt,
      [
        #align(horizon)[
          #grid(
            rows: (auto, auto, auto, auto),
            row-gutter: 26pt,
            align: horizon,
            bar-row("对齐不统一", "32", 32fr, 68fr),
            bar-row("字号层级混乱", "26", 26fr, 74fr),
            bar-row("行距过紧", "22", 22fr, 78fr),
            bar-row("强调色过多", "20", 20fr, 80fr),
          )
        ]
      ],
      [
        #v(16pt)
        #line(length: 100%, stroke: 0.5pt + T.grey2)
        #v(10pt)
        #grid(
          columns: (1fr, auto),
          column-gutter: 18pt,
          text(font: SRC-LT-R, size: 12pt, fill: T.grey3)[样本：十二套模板的首轮评审记录，每页只计最先出现的一类问题。],
          text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.grey3, tracking: 0.12em)[TOP 4 · N = 96 PAGES],
        )
      ],
    )
  ]
]

// ============================================================
// S10 · Split Closing · 收束页
// ============================================================
#slide[
  #grid(
    columns: (412pt, 1fr),
    rows: (540pt,),
    column-gutter: 0pt,
    block(width: 100%, height: 100%, fill: T.ink, inset: (x: 46pt, y: 38pt))[
      #block(width: 100%, height: 100%)[
        #grid(
          rows: (auto, 1fr, auto),
          row-gutter: 0pt,
          [#text(font: SRC-LT-DB, weight: W-DB, size: 10pt, fill: T.grey2, tracking: 0.14em)[CLOSING · 08]],
          align(horizon)[
            #text(font: SRC-LT-EL, weight: W-EL, size: 78pt, fill: T.paper, tracking: -0.02em)[对齐。]
            #v(14pt)
            #text(font: SRC-LT-EL, weight: W-EL, size: 78pt, fill: T.paper, tracking: -0.02em)[再对齐。]
            #v(26pt)
            #rect(width: 64pt, height: 8pt, fill: T.accent)
            #v(16pt)
            #text(font: SRC-LT-M, weight: W-M, size: 14pt, fill: T.grey2)[版式设计，是让每一处位置都有理由。]
          ],
          [
            #text(font: SRC-LT-DB, weight: W-DB, size: 9.5pt, fill: T.grey3, tracking: 0.12em)[SWISS GRID · 黑体字族]
          ],
        )
      ]
    ],
    block(width: 100%, height: 100%, inset: (x: 44pt, y: 34pt))[
      #block(width: 100%, height: 100%)[
        #grid(
          rows: (auto, auto, 1fr, auto),
          row-gutter: 0pt,
          [
            #chrome("TAKEAWAYS", "08 / 08")
            #v(22pt)
            #text(font: SRC-LT-EL, weight: W-EL, size: 34pt, fill: T.ink)[带走三句话]
            #v(20pt)
            #line(length: 100%, stroke: 0.5pt + T.grey2)
          ],
          [],
          [
            #v(18pt)
            #let take(no, txt) = block(below: 16pt)[
              #grid(
                columns: (auto, 1fr),
                column-gutter: 14pt,
                align: top,
                text(font: SRC-LT-EL, weight: W-EL, size: 22pt, fill: T.accent-display, tracking: -0.02em)[#no],
                text(font: SRC-LT-R, size: 14pt, fill: T.ink)[#txt],
              )
            ]
            #take("01", [先定内容类型与温度，再选主题、字体和版式。])
            #take("02", [所有间距落在八点网格，所有元素贴同一条左边线。])
            #take("03", [单色锚点、越大越细、直角纯色、校验后再交付。])
          ],
          [
            #footer-chrome()
          ],
        )
      ]
    ],
  )
]
