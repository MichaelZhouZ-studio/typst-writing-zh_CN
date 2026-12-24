// ============================================================
// 思源版（可商用）：本目录为顶层思源字族模板，与 classic/ 方正版自用并存，勿互相覆盖；选版按 SKILL.md 工作流第 0 步。
// 字体策略：思源宋体 Source Han Serif SC（正文/小标宋，Regular/Medium）与思源黑体 Source Han Sans（各级标题）混排。
// 字族降级：原 FZ 书宋/仿宋/小标宋/楷体 → Source Han Serif SC（正文、小标宋、楷体、仿宋/落款位，Regular/Medium）；
//   原 FZ 黑体/兰亭黑 EL/R/M/DB → Source Han Sans（各级标题，Light/Regular/Medium/Bold，均为本机真实字重）。
//   思源无楷体/仿宋/小标宋/兰亭黑字族，统一用宋体常规或黑体字重替代，
//   绝不伪造思源楷体/仿宋族名，也不混入 SimSun / SimHei 等系统字体。
// 字号：@preview/pointless-size:0.1.2 的 zh(n)，版本不变。
// assets/templates/classic/ 是个人自用版（本地字族，可能不适用于商用）；本目录为可商用版。
// ============================================================
// 中文标准文书写作模板（规范版式 · v5 定稿）
// 版式参照国家标准规范的版心与字号约定（A4、四边 24mm、固定 28pt 行距网格），字号按需求设定：
//   正文        小四 思源宋体 Regular（固定行距 28 磅，段间也落在同一网格）
//   抬头(收文单位) 同正文字号 思源宋体 Regular（顶格）
//   大标题      二号 思源宋体 Medium（回行时词意完整，不加标点）
//   一级标题    三号 思源黑体 Medium  一、
//   二级标题    四号 思源黑体 Medium  （一）
//   三级标题    小四 思源黑体 Regular  1.
//   四级标题    小四 思源黑体 Light  （1）
//   落款        同正文字号 思源宋体 Regular（拉丁数字用 Times New Roman；正文下空一行，
//               日期右空四字，署名以日期为准居中）
//   目录        一级条目 思源黑体 Medium；其余条目思源宋体 Regular（条目不全粗）
//   页码        两种样式，见下面的 footer-style 参数
//
// 思源版：本目录模板只用思源字族，classic/ 同名模板为自用本地字族版。
//   "source"  思源字族（宋体 + 黑体，SIL OFL 1.1 开源可商用）——默认。
//             非交互或未指定字族时一律用它，不依赖任何需要授权的字体。
//   思源分支的对应关系：正文/仿宋/楷体→思源宋体 Regular，小标宋/大标题→思源宋体 Medium，各级标题→思源黑体；
//   一级/二级/三级/四级标题→思源黑体 Medium / Medium / Regular / Light；
//   仿宋（落款等）→思源宋体 Regular（思源无仿宋字族，用宋体常规替代）。
//   标准文书黑宋混排：黑体排各级标题、宋体排正文；思源宋体字重已补全（Regular/Medium/Bold）；原设计上
//   黑体负责标题、宋体负责正文；其他模板按风格只选其中一支。
//
// 用法：
//   #show: standard.with(
//     title: [标题#linebreak()第二行],
//     doc-title: "标题纯文本（不含换行，用于页脚和文档属性）", // 省略时取 title
//     issuer: "××大学文件",            // 页首单位名，none 则隐藏
//     doc-number: "×大发〔2026〕12号",  // 文号，none 则隐藏
//     recipient: "各学院、各部门：",    // 抬头（收文单位），none 则隐藏
//     signer: "××大学",                // 落款单位
//     date: "2026年12月16日",           // 落款日期
//     toc: true,                        // true：封面 + 目录；false：正文连续排版
//     body-size: zh(-4),                // 小四；改 zh(3) 回标准三号正文
//     line-height: 28pt,                // 固定行距，正文与标题都落在同一基线网格
//     footer-style: "file",             // "file"：小五黑体文档标题 + 小五楷体第x页 共x页
//                                       // "gb"  ：国标式四号书宋 — x —（单页右、双页左）
//   )
//   页脚样式每次新建文档时先问用户要哪一种，再填 footer-style。
//   然后正文用 = / == / === / ==== 表示一至四级标题。
//   各标题的文字可直接写中文或数字/字母，数字与字母会自动用 Times New Roman。
//   标题缩进：一至四级标题统一左空二字（方案 A），回行顶格。
//
// 页面：A4，上下左右页边距均为 24mm（2.4cm，参考 Word 默认版式）。
// 已知偏差：两级标题直接相邻（中间没有正文）时，基线间距取决于后一个标题：
//   后一个为一级（三号）31.72pt、二级（四号）30.22pt、四级（小四）28.23pt，
//   后一个为三级（小四）28.00pt。其余所有行（正文、标题、段落、落款）基线间距均为 28pt。
//
// 需要的字体（两个分支都只用所选字族，不挂 SimSun / SimHei 等系统字体做回退；
// 交付前用 python scripts/typst_lint.py 或 typst fonts 确认所选字族已安装，
// 缺字体时 Typst 会退到默认字体，版式会明显变化）：
//   思源分支：思源宋体 Source Han Serif SC（Regular / Medium / Bold）+
//             思源黑体 Source Han Sans（Light / Regular / Medium / Bold，本机真实字重）+ Times New Roman
//             下载：思源黑体 https://github.com/adobe-fonts/source-han-sans
//                   思源宋体 https://github.com/adobe-fonts/source-han-serif
//             Noto Sans SC / Noto Serif SC 与思源同源但族名不同，不能代替上面两个族名。
//
// 编译：typst compile zh-standard.typ
// 依赖：@preview/pointless-size:0.1.2
// ============================================================

#import "@preview/pointless-size:0.1.2": zh

#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验

// 思源族名写成候选列表，按顺序取第一个已安装的。不同发行包的族名后缀不一样：
// 区域子集（SourceHanSerifSC-Regular.otf）的族名带 SC / CN 后缀，
// 多语言合装版（SourceHanSerif.ttc）不带后缀，几种写法都属于思源。
// 用 typst fonts 可以查看本机的实际族名。Noto Sans SC / Noto Serif SC 与思源同源
// 但族名不同，不写进下面的列表，模板也不会把它们当作思源使用。
// 本机真实族名（typst.Fonts 实测）：思源黑体 "Source Han Sans"、思源宋体 "Source Han Serif SC"。
// 系统自带宋体仅 Heavy(900)，已额外安装完整字重到仓库外目录并通过 TYPST_FONT_PATHS 加载，
// 现在 Regular(400)/Medium(500)/Bold(700) 真实可用（见 scripts/typst_doctor.py 自检）。
// 候选列表只写真实族名，不写 SC/CN 后缀变体，避免回退到系统书法字体。
#let S-SERIF = ("Source Han Serif SC",)
#let S-SANS  = ("Source Han Sans",)

// 族名。两个分支都只列所选字族的字体，不挂 SimSun / SimHei 等系统字体做回退，
// 否则缺字体时会被悄悄替换；字体缺失检查交给 scripts/typst_lint.py（见下）。
// 角色对照 classic 原版：正文/仿宋/楷体/落款=宋体 Regular；小标宋/大标题=宋体 Medium；
// 各级标题=黑体（Medium/Regular/Light）；标准文书黑宋混排，不整篇黑体、不用 Heavy。
#let F-BODY  =  S-SERIF 
#let F-XBS   =  S-SERIF 
#let F-HEI   =  S-SANS 
#let F-KAI   =  S-SERIF 
#let F-FANG  =  S-SERIF 
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas", "Source Han Sans")) // 代码/raw 等宽候选

#let W-BODY  =  400  // 正文：思源宋体 Regular
#let W-TITLE =  700  // 大标题：思源宋体 Bold
#let W-H1    =  700  // 一级：思源黑体 Bold
#let W-H2    =  600  // 二级：思源黑体 SemiBold
#let W-H3    =  600  // 三级：黑 SemiBold
#let W-H4    =  500  // 四级：黑 Medium（黑体族差异 + 字号区分，Light 太细）
#let W-FANG  =  400  // 落款/仿宋位：思源宋体 Regular
#let W-LABEL =  600  // 目录一级条目：黑 SemiBold（页脚文档标题用 W-BODY regular，普通条目宋体 400，不全粗）
// 字重层级克制：正文与目录条目 Regular；大标题与一级标题 Medium；
// 二级 SemiBold、三级 SemiBold、四级 Medium；大标题/一级用 Bold 700，禁止 Heavy 900；目录普通条目保持宋体 Regular。

// ---------- 字体缺失检测 ----------
// Typst 语言层没有枚举本机字体的 API（0.15 的 text 下没有 fonts 字段），模板内无法自检；
// 检测交给 scripts/typst_lint.py：它会按文件顶部的 FONTSET 只校验所选字族：
//   python scripts/typst_lint.py assets/templates/zh-standard.typ
// 缺思源字族时安装（SIL OFL 1.1，可免费商用）：
//   思源黑体 https://github.com/adobe-fonts/source-han-sans
//   思源宋体 https://github.com/adobe-fonts/source-han-serif
// Noto Sans SC / Noto Serif SC 与思源同源但族名不同，不会被模板当作思源使用。

// ---------- 层次序数：一、/（一）/1./（1） ----------
#let std-numbering(..nums) = {
  let n = nums.pos()
  if n.len() == 1 {
    numbering("一、", n.at(0))
  } else if n.len() == 2 {
    "（" + numbering("一", n.at(1)) + "）"
  } else if n.len() == 3 {
    numbering("1.", n.at(2))
  } else if n.len() == 4 {
    "（" + numbering("1", n.at(3)) + "）"
  } else {
    numbering("1.1.1.1.1", ..n)
  }
}

// 各字体的行高系数（一行文字的高度 ÷ 字号），由 measure() 实测：
//   方正黑体 16pt → 14.38pt（0.8988）
//   方正楷体 16pt → 13.81pt（0.8633）
// 行距固定时，段间距 = 行距 - 行高，才能让每行基线严格等距。
#let ss-ratio = 0.8633
#let lt-ratio = 0.88
#let hei-ratio = 0.8988
#let kai-ratio = 0.8633
#let fs-ratio = 0.8831

#let standard(
  title: [关于进一步规范全校文稿#linebreak()排版格式的通知],
  doc-title: none, // 页脚与文档属性用的标题纯文本（不含换行）；none 时取 title
  issuer: "××大学文件",
  doc-number: "×大发〔2026〕12号",
  recipient: "各学院、各部门：",
  signer: "××大学",
  date: "2026年12月16日",
  body-size: zh(-4),
  line-height: 28pt,
  toc: true,
  footer-style: "file",
  body,
) = {
  let running-title = if doc-title != none { doc-title } else { title }
  set document(title: running-title, author: signer, description: if doc-title != none { "标准文书：" + doc-title } else { "标准文书" }, keywords: ("标准文书", "公文"))

  // 行高系数（一行文字高度 ÷ 字号，实测）：思源黑体 0.7331
  let serif-r =  0.7288 
  let sans-r  = 0.7331
  let hb = serif-r * body-size  // 正文行高
  let latin = (name: "Times New Roman", covers: "latin-in-cjk")
  let fs-latin = (latin, ..F-FANG)

  // 各级标题：字体、字号、字重、行高系数（一级三号 Bold、二级四号 SemiBold、三级小四 SemiBold、四级小四 Medium）
  let heading-defs = (
    (font: F-HEI, size: zh(3), weight: W-H1, ratio: sans-r),
    (font: F-HEI, size: zh(4), weight: W-H2, ratio: sans-r),
    (font: F-HEI, size: zh(-4), weight: W-H3, ratio: sans-r),
    (font: F-HEI, size: zh(-4), weight: W-H4, ratio: sans-r),
  )
  

  // ---------- 页面 ----------
  // A4，上下左右页边距 24mm（2.4cm，参考 Word 默认版式）。
  // 页脚排在版心下方约 7mm；若改页边距，页脚会随版心下边缘一起移动。
  set page(
    paper: "a4",
    margin: 24mm,
    numbering: "1",
    footer-descent: if footer-style == "gb" { 2.7mm } else { 4mm },
  )
  set text(
    lang: "zh",
    region: "CN",
    font: F-BODY,
    size: body-size,
    cjk-latin-spacing: none,
  )
  set par(
    justify: true,
    leading: line-height - hb, // 行距 = 行距基准 - 行高
    spacing: line-height - hb, // 段间距取同一值，段间也落在 28pt 网格上
    first-line-indent: (amount: 2em, all: true),
  )

  // ---------- 标题层级 ----------
  set heading(numbering: std-numbering)
  show heading: it => {
    let d = heading-defs.at(calc.min(it.level, 4) - 1)
    let hh = d.ratio * d.size
    let nums = counter(heading).at(it.location())
    let num = if it.numbering != none { std-numbering(..nums) } else { none }
    block(
      above: line-height - hh, // 上一行基线 → 本行基线 = 28pt
      below: line-height - hb, // 本行基线 → 下一行基线 = 28pt
      width: 100%,
    )[
      #set par(leading: line-height - hh, first-line-indent: 0pt, justify: false)
      #h(2 * body-size) // 方案 A：各标题统一左空二字
      #text(font: d.font, size: d.size, weight: d.weight)[#num#it.body]
    ]
  }

  // ---------- 页脚 ----------
  // footer-style: "file" → 小五思源黑体文档标题 + 小五思源黑体“第 x 页 共 x 页”
  //               "gb"   → 国标式：四号思源黑体“— x —”，单页居右、双页居左
  set page(footer: context {
    let hide = toc and here().page() == 1 // 有封面时首页不排页码
    if not hide {
      if footer-style == "gb" {
        set text(font: F-BODY, weight: W-BODY, size: zh(4))
        let num = [—#counter(page).display()—]
        if calc.odd(here().page()) {
          align(right)[#num#h(1em)]
        } else {
          align(left)[#h(1em)#num]
        }
      } else {
        set text(size: zh(-5))
        align(center)[#text(font: F-HEI, weight: W-BODY)[#running-title]#h(1em)#text(font: F-KAI, weight: W-BODY)[第#counter(page).display()页　共#counter(page).final().first()页]]
      }
    }
  })

  // ---------- 封面：页首标识 + 标题 ----------
  v(18mm)
  if issuer != none {
    align(center)[
      #text(font: F-XBS, weight: W-TITLE, size: zh(0), fill: rgb("#d40000"))[#issuer]
    ]
    v(6mm)
  }
  if doc-number != none {
    align(center)[
      #text(font: fs-latin, weight: W-FANG, size: zh(3))[#doc-number]
    ]
    v(3mm)
    line(length: 100%, stroke: 1pt + rgb("#d40000"))
  }

  v(26mm)
  align(center)[
    // 大标题两行之间拉开：基线间距约为字号的 1.87 倍（≈ Word 1.5 倍行距）
    #set par(leading: 0.97em, first-line-indent: 0pt)
    #text(font: F-XBS, size: zh(2), weight: W-TITLE)[#title]
  ]
  v(line-height)

  if toc {
    v(1fr)
    align(center)[
      #text(font: fs-latin, weight: W-FANG, size: zh(3))[#signer]
      #linebreak()
      #text(font: fs-latin, weight: W-FANG, size: zh(3))[#date]
    ]
    v(6mm)

    // ---------- 目录 ----------
    pagebreak()
    align(center)[
      #text(font: F-XBS, size: zh(2), weight: W-TITLE)[目　录]
    ]
    v(4mm)
    // 目录行距：正文小四时取 24pt 基线间距（约 1.5 倍），一级条目上下再多留一点
    show outline.entry: set block(above: 13.6pt, below: 13.6pt)
    show outline.entry.where(level: 1): set block(above: 24pt, below: 13.6pt)
    show outline.entry: it => {
      // 一级条目 思源黑体 SemiBold；其余条目 思源宋体 Regular（整页不全粗）
      let f = if it.level == 1 { F-HEI } else { F-BODY }
      let w = if it.level == 1 { W-LABEL } else { W-BODY }
      link(it.element.location(), text(font: f, weight: w, it.indented(it.prefix(), it.inner(), gap: 0pt)))
    }
    outline(title: none, depth: 3)
    pagebreak()
  }

  // ---------- 抬头（收文单位） ----------
  // 顶格编排，字号与正文一致（正文用小四时，抬头也用小四书宋）。
  if recipient != none {
    set par(first-line-indent: 0pt)
    text(size: body-size)[#recipient]
    parbreak()
  }

  // ---------- 正文 ----------
  body

  // ---------- 落款 ----------
  // 规范版式：正文下空一行，日期右空四字，署名以日期为准居中。
  // 字号随正文字号，改用仿宋字位（思源分支为宋体细体，数字用 Times New Roman），以便与正文区分。
  let hl = serif-r * body-size
  block(above: 2 * line-height - hl, breakable: false, width: 100%)[
    #context {
      let sg = text(font: fs-latin, weight: W-FANG, size: body-size)[#signer]
      let dt = text(font: fs-latin, weight: W-FANG, size: body-size)[#date]
      let w = calc.max(measure(sg).width, measure(dt).width)
      let inset-r = 4 * body-size // 日期右空四字（按正文字号）
      align(right)[
        #block(width: w + inset-r)[
          #align(left)[
            #block(width: w)[
              #set par(leading: line-height - hl, spacing: 0pt, first-line-indent: 0pt, justify: false)
              #set align(center)
              #sg
              #linebreak()
              #dt
            ]
          ]
        ]
      ]
    }
  ]
}

// ============================================================
// 示例内容
// ============================================================

#show: standard.with(
  title: [关于进一步规范全校文稿#linebreak()排版格式的通知],
  doc-title: "关于进一步规范全校文稿排版格式的通知",
  issuer: "××大学文件",
  doc-number: "×大发〔2026〕12号",
  recipient: "各学院、各部门：",
  signer: "××大学",
  date: "2026年12月16日",
)

= 总体要求

为进一步提高全校各类文稿的排版质量，现就规范文稿写作与排版有关事项通知如下。

== 工作原则

坚持统一规范、简明实用、便于归档的原则，把版式规范作为提升文稿质量、提高办理效率的重要环节，推动文稿处理工作制度化、规范化。

== 工作目标

到2027年底，各单位文稿格式合格率达到98%以上，文稿平均办理时限压减20%，形成统一规范、务实高效的文稿运行机制。

= 主要任务

== 规范版式

=== 统一字体字号


正文统一使用小四号思源宋体 Regular，大标题使用二号思源宋体 Medium；一至四级标题均使用思源黑体，依次为三号 Medium、四号 Medium、小四 Regular、小四 Light。标题中的数字和字母使用 Times New Roman。


==== 正文排版

正文每段首行缩进两字，回行顶格；行距固定为28磅；页边距上下左右均为24毫米（2.4厘米）。正文中的数字、年份、日期使用阿拉伯数字，年份应标全称，月、日不编虚位。

==== 标题排版

标题居中排布，回行时做到词意完整、排列对称、长短适宜，一般使用梯形或菱形；标题不加标点，不使用黑体、楷体代替小标宋。

=== 统一编号

文中结构层次序数依次使用“一、”“（一）”“1.”“（1）”，分别对应一至四级标题。不得跳级使用，不得混用字体。

== 规范引用

引用文件应当先引标题，后引文号。引用外文应当注明中文含义。使用非规范简称时，应当在首次出现时说明，并在全文保持一致。

= 工作要求

== 加强组织落实

各单位要把文稿规范化建设摆上重要日程，明确分管负责人和具体承办人员，健全审核、归档机制，确保各项要求落到实处。

== 强化监督检查

学校办公室将定期开展文稿格式抽查，对格式不规范、要素不完整、报送不及时的单位进行通报，并纳入年度工作考核。

== 做好宣传培训

各单位要结合实际开展文稿写作培训，切实提高工作人员的文字综合能力。

请各单位于2027年1月31日前将贯彻落实情况书面报送学校办公室。
