// ============================================================
// 思源版（可商用）：本目录为顶层思源字族模板，与 classic/ 方正版自用并存，勿互相覆盖；选版按 SKILL.md 工作流第 0 步。
// 字体策略：只用 Source Han Serif SC（宋体：大标宋/小标宋/正文/导语，本机已补齐全字重，用 Regular/Medium/Bold）与 Source Han Sans（黑体：标签/元数据/巨型数字，Light/Medium/Bold）。
// 字族降级：原 FZ 书宋/仿宋/小标宋/楷体 → Source Han Serif SC Regular；
//   原 FZ 黑体/兰亭黑 EL/R/M/DB → Source Han Sans（Light/Regular/Medium/Bold，本机真实字重）。
//   思源无楷体/仿宋/小标宋/兰亭黑字族，统一用宋体常规或黑体字重替代，
//   绝不伪造思源楷体/仿宋族名，也不混入 SimSun / SimHei 等系统字体。
// 字号：@preview/pointless-size:0.1.2 的 zh(n)，版本不变。
// assets/templates/classic/ 是个人自用版（本地字族，可能不适用于商用）；本目录为可商用版。
// ============================================================
// 中文电子杂志风长文模板（A4 竖版）· Typst 0.15
// 风格来源：guizang-ppt-skill 风格 A「电子杂志 × 电子墨水」
//   + huashu-design 排印推理（字号音阶 / 行长 / 8pt 间距 / 打磨环）
//
// 思源版：本目录模板只用思源字族，classic/ 同名模板为自用本地字族版。
//   "source"  思源字族（SIL OFL 1.1 开源可商用）——全新部署且无方正字体时用；
//   杂志风固定以宋体位承担正文与标题（衬线叙事气质），黑体位只承担标签 / 元数据 / 强调，
//   字位分工（方正 → 思源映射）：封面大字 大标宋→思源宋体 Medium｜文章标题 小标宋→思源宋体 Medium｜
//   正文 书宋→思源宋体 Regular｜导语 / 引文 楷体→思源宋体 Regular（无楷体字族）｜强调 黑体→思源黑体 Medium｜
//   栏目标签 / 元数据 兰亭中黑→思源黑体 Medium｜辅助说明 兰亭准黑 / 兰亭黑→思源黑体 Regular｜
//   巨型数字 兰亭纤黑→思源黑体 Light（越大越细）。
//
// 主题 token：MAG-THEMES 内置 5 套杂志色板，改 THEME 一处即可换肤。
//   一份文档只用一个主题，不中途换色；版面内只引用 T.paper / T.ink /
//   T.accent / T.accent-ink / T.panel / T.muted / T.line 等语义色。
//
// 编译：typst compile zh-magazine.typ
// source 分支需思源宋体 / 思源黑体（下载：https://github.com/adobe-fonts/source-han-serif
//   （思源版不再列方正族名；字族降级见文件头说明。）
// ============================================================

#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验

// 思源族名候选列表（区域子集族名带 SC / CN 后缀，合装版不带）；
// Noto Sans SC / Noto Serif SC 与思源同源但族名不同，不写进列表、不会被当作思源使用。
#let S-SERIF = ("Source Han Serif SC",) // 思源宋体：大标宋/小标宋/正文/导语用 Bold/Medium/Regular（本机已补齐全字重）
#let S-SANS  = ("Source Han Sans",) // 思源黑体：标签/元数据/巨型数字用 Light/Medium/Bold

#let SRC-DBS   =  S-SERIF    // 大标宋位→思源宋体 Bold
#let SRC-XBS   =  S-SERIF    // 小标宋位→思源宋体 Medium
#let SRC-SONG  =  S-SERIF    // 正文书宋位→思源宋体 Regular
#let SRC-KAI   =  S-SERIF    // 导语/引文楷体位→思源宋体 Regular
// 黑体位（标签 / 元数据 / 强调 / 巨型数字）；思源分支统一思源黑体、靠字重分层
#let SRC-HEI   =  S-SANS            // 方正黑体_GBK
#let SRC-LT-EL =  S-SANS  // 方正兰亭纤黑简体（巨型数字）
#let SRC-LT-R  =  S-SANS   // 方正兰亭黑简体（图注 / 说明）
#let SRC-LT-M  =  S-SANS   // 方正兰亭准黑简体（页脚 / 辅助）
#let SRC-LT-DB =  S-SANS  // 方正兰亭中黑简体（标签 / 元数据）

// 字重：方正各体只有 400 一档（靠换族分层）；思源分支用真实字重分层
#let W-DISPLAY =  "bold"    // 大标宋 / 小标宋标题位：思源宋体 Bold 700（禁止 Heavy 900）
#let W-GIANT   =  "light"   // 兰亭纤黑巨型数字位（越大越细）
#let W-ENTRY   =  "medium"  // 目录/小节条目标题位：思源宋体 Medium（避免整页同粗细）
#let W-STRONG  =  "bold"    // 黑体强调位：思源黑体 Bold 700
#let W-KAI     =  "regular" // 楷体位：思源宋体 Regular（思源无楷体字族）
#let F-RAW = ("DejaVu Sans Mono", "Consolas", "Source Han Sans") // 等宽优先，中文回退真实思源黑体
#show raw: set text(font: F-RAW) // 代码/raw 统一等宽候选（须在 F-RAW 定义之后）

// ---------- 杂志主题色板（5 套预设，语义 token） ----------
#let MAG-THEMES = (
  "ink-classic": (
    name: "墨水经典", paper: rgb("#f1efea"), ink: rgb("#0a0a0b"),
    accent: rgb("#111111"), accent-ink: rgb("#111111"), accent-on: rgb("#f1efea"),
    panel: rgb("#e7e3da"), muted: rgb("#6b665d"), line: rgb("#c9c3b6"),
  ),
  "indigo-porcelain": (
    name: "靛蓝瓷", paper: rgb("#f1f3f5"), ink: rgb("#0a1f3d"),
    accent: rgb("#315d93"), accent-ink: rgb("#315d93"), accent-on: rgb("#f1f3f5"),
    panel: rgb("#e3e8ee"), muted: rgb("#5a6a7e"), line: rgb("#bcc8d6"),
  ),
  "forest-ink": (
    name: "森林墨", paper: rgb("#f5f1e8"), ink: rgb("#1a2e1f"),
    accent: rgb("#2e6b4f"), accent-ink: rgb("#2e6b4f"), accent-on: rgb("#f5f1e8"),
    panel: rgb("#e9e2d4"), muted: rgb("#5c6a5f"), line: rgb("#c8c2b0"),
  ),
  "kraft-paper": (
    name: "牛皮纸", paper: rgb("#eedfc7"), ink: rgb("#2a1e13"),
    accent: rgb("#9b5a2e"), accent-ink: rgb("#804212"), accent-on: rgb("#eedfc7"),
    panel: rgb("#e3d1b4"), muted: rgb("#6d5a44"), line: rgb("#c3aa85"),
  ),
  "dune": (
    name: "沙丘", paper: rgb("#f0e6d2"), ink: rgb("#1f1a14"),
    accent: rgb("#8f7650"), accent-ink: rgb("#705833"), accent-on: rgb("#f0e6d2"),
    panel: rgb("#e5d8bf"), muted: rgb("#6f6453"), line: rgb("#c8b898"),
  ),
)

// ============================================================
// 一期一主题：改这里切换色板，不要在页面里写 hex
// ============================================================
#let THEME = "ink-classic"
#let T = MAG-THEMES.at(THEME)

// 单双号习惯：issue / title / author 在文首统一填写
#let issue = "07"
#let mag-title = "慢下来的版面"
#let mag-sub = "THE QUIET GRID"

// ---------- 全局排版：中文长文默认值 ----------
#set document(title: mag-title + " · " + mag-sub, author: "编辑部", description: "电子杂志长文：" + mag-title, keywords: ("电子杂志", "长文"))
#set text(lang: "zh", region: "CN", font: SRC-SONG, size: 10.5pt, fill: T.ink)
#set par(
  justify: true,
  leading: 0.82em,
  spacing: 0.5em,
  first-line-indent: (amount: 2em, all: true),
)
#show strong: set text(font: SRC-HEI, weight: W-STRONG)
#show emph: set text(font: SRC-KAI, weight: W-KAI)
#show footnote.entry: set text(size: 7.5pt, font: SRC-LT-R)

// ---------- 语义化小组件 ----------
#let kicker(it) = text(font: SRC-LT-DB, size: 7.5pt, fill: T.accent-ink, tracking: 0.14em, [#it])
#let meta(it) = text(font: SRC-LT-M, size: 7.8pt, fill: T.muted, tracking: 0.04em, [#it])
#let hair(color: T.line, thickness: 0.5pt) = line(length: 100%, stroke: thickness + color)

// 正文段落：首行缩进 2 字、两端对齐、行距约 1.82 倍
#let p(body) = par(
  first-line-indent: (amount: 2em, all: true),
  justify: true,
  leading: 0.82em,
  spacing: 0.5em,
  body,
)

// 文章标题块
#let section-head(k, title) = block(below: 10pt)[
  #kicker(k)
  #v(5pt)
  #text(font: SRC-XBS, weight: W-DISPLAY, size: 28pt, fill: T.ink)[#title]
]

// 数据大字报：细强调线 + 巨型数字 + 标签 + 一句注
#let kpi(number, unit, label, note) = block(width: 100%, breakable: false)[
  #hair(color: T.accent, thickness: 1.4pt)
  #v(9pt)
  #kicker(label)
  #v(5pt)
  #text(font: SRC-LT-EL, weight: W-GIANT, size: 40pt, fill: T.accent)[#number#text(size: 14pt, font: SRC-LT-M)[#unit]]
  #v(3pt)
  #text(font: SRC-LT-R, size: 8.2pt, fill: T.muted)[#note]
]

// 大引用：左强调竖线 + 小标宋引文 + 楷体出处
#let pull-quote(q, source: none) = block(
  width: 100%,
  inset: (left: 14pt, y: 2pt),
  stroke: (left: 1.8pt + T.accent),
)[
  #text(font: SRC-XBS, weight: W-DISPLAY, size: 18pt, fill: T.ink, q)
  #if source != none [
    #v(6pt)
    #text(font: SRC-KAI, size: 9pt, fill: T.muted)[—— #source]
  ]
]

// 图片占位块：真实项目替换为 image("fig/xxx.png", width: 100%)
#let figure-box(height: 104pt, tag: "GRID 12", cap: "") = block(width: 100%, breakable: false)[
  #rect(width: 100%, height: height, fill: T.panel, stroke: none)[
    #align(center + horizon)[
      #text(font: SRC-LT-EL, weight: W-GIANT, size: 34pt, fill: T.accent, tracking: 0.06em)[#tag]
    ]
  ]
  #v(5pt)
  #text(font: SRC-LT-R, size: 8pt, fill: T.muted)[#cap]
]

// 页脚 chrome：一根发丝线 + 左刊名 / 中栏目 / 右页码
#let footer() = context {
  set text(font: SRC-LT-M, size: 7.2pt, fill: T.muted)
  set par(first-line-indent: 0em)
  let cur = counter(page).get().first()
  let total = counter(page).final().first()
  let section = if cur == total { "COLOPHON" } else { "专题 · ESSAY" }
  hair()
  v(5pt)
  grid(
    columns: (1fr, auto, 1fr),
    column-gutter: 12pt,
    text(tracking: 0.08em)[#mag-title · #mag-sub],
    [#section],
    align(right)[#meta[ISSUE #issue]#h(8pt)#numbering("01", cur)#h(2pt)/#h(2pt)#numbering("01", total)],
  )
}

// 普通内页外壳：A4 + 页脚 chrome + 纸色底
#let pg(body) = page(paper: "a4", margin: (top: 1.9cm, bottom: 1.7cm, left: 2.0cm, right: 2.0cm), fill: T.paper, footer: footer())[
  #set par(first-line-indent: 0em, justify: false)
  #body
]

// ============================================================
// P1 · 封面
// ============================================================
#page(paper: "a4", margin: (top: 1.7cm, bottom: 1.6cm, left: 1.8cm, right: 1.8cm), fill: T.paper, footer: none)[
  #set par(first-line-indent: 0em, justify: false)
  #block(width: 100%, height: 100%)[
  #grid(
    columns: (1fr,),
    rows: (auto, 1fr, auto),
    row-gutter: 14pt,
    [
      #grid(columns: (1fr, auto), kicker[FIELD NOTES · 冬季刊], kicker[NO. #issue / 2026])
    ],
    align(left + horizon)[
      #kicker[本期专题 · #mag-sub]
      #v(14pt)
      #block[#set par(leading: 0.3em); #text(font: SRC-DBS, weight: W-DISPLAY, size: 62pt, fill: T.ink, tracking: 0.01em)[慢下来的#linebreak()#text(fill: T.accent)[版面]]]
      #v(20pt)
      #grid(
        columns: (1.1fr, 1fr),
        column-gutter: 28pt,
        block[#set par(leading: 0.62em); #text(font: SRC-KAI, size: 13pt, fill: T.ink)[版面的克制，不是留白很多，而是每一条线、每一个字号都有理由。]],
        block[#set par(leading: 0.82em); #text(font: SRC-LT-M, size: 8.6pt, fill: T.muted, tracking: 0.03em)[从栅格、音阶到呼吸感，本期用一份可执行的设计规则，讨论中文长文怎样排得安静、准确、有节奏。]],
      )
    ],
    align(bottom)[
      #grid(
        columns: (1fr, auto),
        column-gutter: 22pt,
        align: bottom,
        [
          #hair(color: T.ink, thickness: 0.6pt)
          #v(9pt)
          #grid(
            columns: (1fr, 1fr, 1fr, 1fr),
            column-gutter: 10pt,
            [  #kicker[专题] #v(2pt) #meta[版式设计]  ],
            [  #kicker[方法] #v(2pt) #meta[排印推理]  ],
            [  #kicker[期号] #v(2pt) #meta[NO. 07]  ],
            [  #kicker[日期] #v(2pt) #meta[2026.12]  ],
          )
        ],
        text(font: SRC-LT-EL, weight: W-GIANT, size: 56pt, fill: T.accent, tracking: -0.02em)[#issue],
      )
    ],
  )
  ]
]

// ============================================================
// P2 · 卷首语 + 本期目录
// ============================================================
#pg[
  #grid(
    columns: (1.35fr, 1fr),
    column-gutter: 24pt,
    align: top,
    [
      #kicker[EDITOR'S NOTE · 卷首语]
      #v(6pt)
      #text(font: SRC-XBS, weight: W-DISPLAY, size: 28pt, fill: T.ink)[先让内容，#linebreak()找到它的形状]
      #v(14pt)
      #p[打开一份文档，读者最先感到的往往不是文采，而是呼吸：行与行之间有没有余地，标题落下时有没有分量，翻到新的一页时视线能不能立刻找到入口。这些感受背后并不神秘，它们由几个可以写下来的数决定——正文字号、行距、行长，以及所有间距共享的那条网格。]
      #p[杂志感的反面不是朴素，而是没有理由的装饰。把标题换成手写体、给每个段落加一条色带、在空白处补一枚图标，看起来热闹，却让内容失去了秩序。真正耐看的版面，通常只在两三个地方用力：一个足够大的字号反差，一条始终对齐的轴线，一种克制的强调色。]
      #p[这一期我们把版面拆成三件事：首先是排印的音阶与行长，让每一行字停在眼睛舒服的位置；其次是网格与间距，让每一处留白都能被解释；最后是打磨，把初稿当成草稿，逐页看、挑最伤的三处、改完再看。]
      #v(12pt)
      #pull-quote([好版面不是装饰出来的，而是从内容的秩序里长出来的。], source: [本期卷首语])
    ],
    block(width: 100%, fill: T.panel, inset: (x: 14pt, top: 16pt, bottom: 14pt))[
      #kicker[CONTENTS · 本期目录]
      #v(10pt)
      #let toc-item(no, title, note) = block(below: 8pt)[
        #grid(
          columns: (auto, 1fr),
          column-gutter: 7pt,
          text(font: SRC-LT-EL, weight: W-GIANT, size: 15pt, fill: T.accent)[#no],
          [
            #text(font: SRC-XBS, weight: W-ENTRY, size: 10.5pt, fill: T.ink)[#title]
            #v(2pt)
            #meta[#note]
          ],
        )
      ]
      #toc-item("01", "呼吸感，是可以被计算的", "文章 · 字号音阶、行长与行高")
      #hair()
      #v(7pt)
      #toc-item("02", "三个数字，决定一页的呼吸", "数据 · 数据大字报与引文排布")
      #hair()
      #v(7pt)
      #toc-item("03", "同一份内容，三种版面温度", "比较 · 克制 / 叙事 / 宣言")
      #v(10pt)
      #hair(color: T.ink, thickness: 0.6pt)
      #v(8pt)
      #meta[本期共 5 页 · 建议阅读 8 分钟 · 封面无页码，内页自 02 起]
    ],
  )
]

// ============================================================
// P3 · 特稿开篇：导语 + 正文 + 旁注
// ============================================================
#pg[
  #section-head("ESSAY · 版式观察", "呼吸感，是可以被计算的")
  #v(2pt)
  #block(width: 86%)[
    #set par(leading: 0.88em)
    #text(font: SRC-KAI, size: 13pt, fill: T.ink)[如果一行字太长，眼睛回行时会迷路；如果行距太紧，汉字会糊成一片。排印不是审美玄学，而是一组可以推导、可以复核的比例。]
  ]
  #v(12pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    meta[撰文 · 编辑部　绘图 · 视觉组　2026.12],
    meta[版面 / 杂志风 A · 主色 / #T.name],
  )
  #v(6pt)
  #hair(color: T.ink, thickness: 0.6pt)
  #v(13pt)
  #grid(
    columns: (7.5fr, 3.5fr),
    column-gutter: 24pt,
    align: top,
    [
      #p[拿到一份内容，先别急着选字体。排印的决策顺序是：先看内容类型——长文阅读、数据密集、营销大字还是界面文案；再看语言构成——纯中文、中西混排还是纯西文；然后定风格温度——安静、中性还是大胆；最后才轮到字体名。顺序反了，页面就会变成字体样张的拼贴。]
      #p[字号也不该凭感觉。先定正文，再乘一个固定比例向上推：1.2 适合信息密集的页面，层级多却不吵；1.25 通用稳妥；1.333 让标题明显跳出，适合长文与报告；1.5 的戏剧性最强，只适合大字报或幻灯片。超过五档层级，读者就开始分不清什么重要。]
      #v(4pt)
      #pull-quote([一行 28 到 32 个汉字，是中文长文最舒服的呼吸节奏。], source: [排印推理 · 行长])
      #v(4pt)
      #p[行长比字体选择更影响可读性。西文正文的舒适区是每行 45 到 75 个字符，最佳约 66 个；中文是方块字，同样宽度承载的信息更多，舒适区缩到每行 22 到 38 字，28 到 32 字最佳。行越长，回行距离越远，就需要更大的行距当“轨道”。中文行高全线比西文高出约 0.2，原因正是汉字没有小写字母之间的天然空隙。]
    ],
    block(width: 100%, fill: T.panel, inset: 14pt)[
      #kicker[MARGINALIA · 旁注]
      #v(8pt)
      #text(font: SRC-XBS, weight: W-ENTRY, size: 11.5pt, fill: T.ink)[三个可执行的比例]
      #v(9pt)
      #let stat(n, unit, label, note) = block(below: 7pt)[
        #set par(leading: 0.55em)
        #text(font: SRC-LT-EL, weight: W-GIANT, size: 23pt, fill: T.accent)[#n#unit]
        #v(3pt)
        #text(font: SRC-LT-DB, size: 8.4pt, fill: T.ink)[#label]
        #v(2pt)
        #text(font: SRC-LT-R, size: 7.8pt, fill: T.muted)[#note]
      ]
      #stat("1.82", "×", "行高 / 字号", "字号加 0.82 em 行距，中文长文的起点。")
      #hair()
      #v(6pt)
      #stat("28", "–32 字", "每行汉字", "22–38 字是舒适区，再长就要加行距补偿。")
      #hair()
      #v(6pt)
      #stat("8", "pt", "间距基准", "段间、栏间、图注的间距都取 8 的倍数。")
      #v(4pt)
      #text(font: SRC-LT-R, size: 7.8pt, fill: T.muted)[图注也是正文：用已校验的浅色，而不是随意调低透明度。]
    ],
  )
]

// ============================================================
// P4 · 数据大字报 + 图文栅格
// ============================================================
#pg[
  #section-head("DATA · 版面常数", "三个数字，决定一页的呼吸")
  #v(4pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 18pt,
    kpi("1.82", "×", "行高 / 字号", "正文 10.5 pt 配 0.82 em 行距，长文久读不糊。"),
    kpi("28–32", "字", "最佳行长", "一行 22–38 字是舒适区，超过 40 字开始迷路。"),
    kpi("8", "pt", "间距基准", "段间、栏间、图注间距全都落在 8 pt 网格。"),
  )
  #v(22pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 24pt,
    align: top,
    pull-quote([字号不是拍脑袋，是从正文字号乘一个固定比例逐级推出来的。], source: [huashu-design · 排印推理]),
    [
      #p[杂志感来自节奏，不来自装饰。大字、细线、留白和少量强调色，只在需要打破平均的地方出现。把每一页都填满，读者反而找不到入口；让一部分空间空着，重要的内容才有机会被看见。]
      #p[排版里的“呼吸”可以使用同一个八点网格，而不必每处重新决定间距。]
    ],
  )
  #v(20pt)
  #grid(
    columns: (1.45fr, 1fr),
    column-gutter: 24pt,
    align: top,
    figure-box(height: 118pt, tag: "GRID 12", cap: "图 01 · 十二列栅格示意：正文占 8 列，侧栏占 4 列，栏间距 24 pt。"),
    [
      #kicker[CHECKLIST · 排印三问]
      #v(9pt)
      #let ask(no, title, note) = block(below: 9pt)[
        #grid(
          columns: (auto, 1fr),
          column-gutter: 9pt,
          text(font: SRC-LT-EL, weight: W-GIANT, size: 16pt, fill: T.accent)[#no],
          [
            #text(font: SRC-XBS, weight: W-ENTRY, size: 11pt, fill: T.ink)[#title]
            #v(2pt)
            #text(font: SRC-LT-R, size: 8pt, fill: T.muted)[#note]
          ],
        )
      ]
      #ask("01", "这一页的主角是谁？", "眯起眼睛看，最先跳出来的必须是最重要的信息。")
      #ask("02", "删掉一个元素会变差吗？", "不会变差就是多余；装饰不能大于内容。")
      #ask("03", "标题比正文大多少？", "主标题至少是正文的 2.5 倍，层级才立得住。")
      #v(2pt)
      #meta[注：所有图片保持直角、无阴影、无圆角。]
    ],
  )
]

// ============================================================
// P5 · 气质比较 + 版权页尾
// ============================================================
#pg[
  #section-head("COMPARE · 气质谱系", "同一份内容，三种版面温度")
  #v(6pt)
  #let tone(no, name, en, body, fit, hot: false) = block(width: 100%, breakable: false)[
    #line(length: 100%, stroke: (if hot { 1.6pt } else { 0.5pt }) + (if hot { T.accent } else { T.line }))
    #v(8pt)
    #text(font: SRC-LT-EL, weight: W-GIANT, size: 21pt, fill: (if hot { T.accent } else { T.muted }))[#no]
    #v(2pt)
    #text(font: SRC-XBS, weight: W-ENTRY, size: 15pt, fill: T.ink)[#name]
    #v(2pt)
    #kicker(en)
    #v(9pt)
    #body
    #v(8pt)
    #text(font: SRC-LT-R, size: 8.2pt, fill: T.muted)[#fit]
  ]
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 18pt,
    align: top,
    tone("01", "克制", "GRID / SWISS",
      [#p[以网格和单色锚点建立秩序，所有元素对齐同一条轴。大字用细字重压场，小字反而更稳。标题越大越细，越小越粗，字号层级靠比例而不是粗体。]],
      [适用：产品发布、数据汇报、技术分享；关键词：直角、纯色、单一强调色。],
      hot: true),
    tone("02", "叙事", "MAGAZINE / FEATURE",
      [#p[衬线标题配书宋正文，元数据用无衬线标签隔开。留白比信息多，允许一页只讲一个故事；引文、旁注与图注承担节奏变化。]],
      [适用：人文观察、品牌特稿、深度报道；关键词：纸感、细线、楷体导语。]),
    tone("03", "宣言", "STATEMENT / POSTER",
      [#p[一页只放一句话，字号做到正文的五到八倍。用整块强调色或满版留白制造停顿，其余信息压到最小的元数据行。多一句都是噪音。]],
      [适用：开场、转折、收束页；关键词：大字、色块、极致对比。]),
  )
  #v(20pt)
  #pull-quote([先决定这一页要解决什么，再决定它长什么样。], source: [版式设计的第一原则])
  #v(22pt)
  #hair(color: T.ink, thickness: 0.6pt)
  #v(7pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 14pt,
    [#kicker[制作] #v(2pt) #meta[typst-writing · 版面设计专题]],
    [#kicker[字体] #v(2pt) #meta[全书思源字族 · 无系统默认字体]],
    [#kicker[主题] #v(2pt) #meta[#T.name · 单一主题不混搭]],
  )
]
