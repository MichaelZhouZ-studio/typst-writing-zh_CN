// ============================================================
// 中文标准文书写作模板（规范版式 · v5 定稿）
// 版式参照国家标准规范的版心与字号约定（A4、四边 24mm、固定 28pt 行距网格），字号按需求设定：
//   正文        小四 宋体族（固定行距 28 磅，段间也落在同一网格）
//   抬头(收文单位) 同正文字号 宋体族（顶格）
//   大标题      二号 加粗宋体（回行时词意完整，不加标点）
//   一级标题    三号 黑体族加粗  一、
//   二级标题    四号 黑体族中粗  （一）
//   三级标题    小四 黑体族常规  1.
//   四级标题    小四 黑体族细体  （1）
//   落款        同正文字号 宋体族细体（拉丁数字用 Times New Roman；正文下空一行，
//               日期右空四字，署名以日期为准居中）
//   目录        一级条目 黑体族中粗；三级条目 宋体中粗；其余 宋体常规
//   页码        两种样式，见下面的 footer-style 参数
//
// 字族分支（换字体只改文件顶部的 FONTSET 一处；7 套模板的写法相同）：
//   "source"  思源字族（思源宋体 + 思源黑体，SIL OFL 1.1 开源可商用）——默认。
//             非交互或未指定字族时一律用它，不依赖任何需要授权的字体。
//   "founder" 方正字族（方正书宋/小标宋/黑体/楷体/仿宋，仅限个人非商业自用，
//             商用需另行取得方正授权）。
//   思源分支的对应关系：书宋→思源宋体 Regular；小标宋→思源宋体 Bold；
//   一级/二级/三级/四级标题→思源黑体 Bold / Medium / Regular / Light；
//   仿宋（落款等）→思源宋体 Light。
//   标准文书必须黑体与宋体混排（黑体排各级标题，宋体排正文），所以思源分支同时用到
//   思源黑体与思源宋体；其他模板按风格只选其中一支。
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
//   思源分支：思源宋体 Source Han Serif（Light / Regular / Bold）+
//             思源黑体 Source Han Sans（Light / Regular / Medium / Bold）+ Times New Roman
//             下载：思源黑体 https://github.com/adobe-fonts/source-han-sans
//                   思源宋体 https://github.com/adobe-fonts/source-han-serif
//             Noto Sans SC / Noto Serif SC 与思源同源但族名不同，不能代替上面两个族名。
//   方正分支：方正书宋 FZShuSong-Z01、方正小标宋 FZXiaoBiaoSong-B05、
//             方正黑体 FZHei-B01、方正楷体 FZKai-Z03、方正仿宋 FZFangSong-Z02 + Times New Roman
//
// 编译：typst compile zh-standard.typ
// 依赖：@preview/pointless-size:0.1.2
// ============================================================

#import "@preview/pointless-size:0.1.2": zh

// ---------- 字体分支："source" 思源（可商用，默认）｜"founder" 方正（个人自用） ----------
#let FONTSET = "source"
#let USE-FZ = FONTSET == "founder"

// 思源族名写成候选列表，按顺序取第一个已安装的。不同发行包的族名后缀不一样：
// 区域子集（SourceHanSerifSC-Regular.otf）的族名带 SC / CN 后缀，
// 多语言合装版（SourceHanSerif.ttc）不带后缀，几种写法都属于思源。
// 用 typst fonts 可以查看本机的实际族名。Noto Sans SC / Noto Serif SC 与思源同源
// 但族名不同，不写进下面的列表，模板也不会把它们当作思源使用。
#let S-SERIF = ("Source Han Serif", "Source Han Serif SC", "Source Han Serif CN")
#let S-SANS  = ("Source Han Sans", "Source Han Sans SC", "Source Han Sans CN")

// 族名。两个分支都只列所选字族的字体，不挂 SimSun / SimHei 等系统字体做回退，
// 否则缺字体时会被悄悄替换；字体缺失检查交给 scripts/typst_lint.py（见下）。
#let F-BODY  = if USE-FZ { ("FZShuSong-Z01",) } else { S-SERIF }
#let F-XBS   = if USE-FZ { ("FZXiaoBiaoSong-B05",) } else { S-SERIF }
#let F-HEI   = if USE-FZ { ("FZHei-B01",) } else { S-SANS }
#let F-KAI   = if USE-FZ { ("FZKai-Z03",) } else { S-SERIF }
#let F-FANG  = if USE-FZ { ("FZFangSong-Z02",) } else { S-SERIF }

// 字重（方正字族只有一个字重 400，靠换族区分；思源用真实字重分层级）
#let W-BODY  = if USE-FZ { 400 } else { 400 } // 正文：宋 Regular
#let W-TITLE = if USE-FZ { 400 } else { 700 } // 大标题：宋 Bold
#let W-H1    = if USE-FZ { 400 } else { 700 } // 一级：黑 Bold
#let W-H2    = if USE-FZ { 400 } else { 500 } // 二级：黑 Medium
#let W-H3    = if USE-FZ { 400 } else { 400 } // 三级：黑 Regular
#let W-H4    = if USE-FZ { 400 } else { 300 } // 四级：黑 Light
#let W-FANG  = if USE-FZ { 400 } else { 300 } // 落款等仿宋位：宋 Light
#let W-LABEL = if USE-FZ { 400 } else { 500 } // 页脚标题 / 目录一级：黑 Medium
#let W-HEAVY = if USE-FZ { 400 } else { 700 } // 页脚/目录强调：黑 Bold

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
//   方正书宋 12pt → 10.36pt（0.8633）
//   方正兰亭中黑 16pt → 14.08pt（0.8800）
//   方正黑体 16pt → 14.38pt（0.8988）
//   方正楷体 16pt → 13.81pt（0.8633）
//   方正仿宋 16pt → 14.13pt（0.8831）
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
  set document(title: running-title, author: signer)

  // 行高系数（一行文字高度 ÷ 字号，实测）：方正各字体不同；思源宋体 0.7288、思源黑体 0.7331
  let serif-r = if USE-FZ { ss-ratio } else { 0.7288 }
  let sans-r  = 0.7331
  let hb = serif-r * body-size  // 正文行高
  let latin = (name: "Times New Roman", covers: "latin-in-cjk")
  // 落款/文号字块：汉字走仿宋位（思源分支为宋体 Light，方正分支为方正仿宋），拉丁字母与数字交给 Times New Roman
  let fs-latin = (latin, ..F-FANG)

  // 各级标题：字体、字号、字重、行高系数（一级三号、二级四号、三级和四级小四）
  let heading-defs = if USE-FZ {
    (
      (font: F-HEI, size: zh(3), weight: W-H1, ratio: lt-ratio),
      (font: F-HEI, size: zh(4), weight: W-H2, ratio: hei-ratio),
      (font: F-HEI, size: zh(-4), weight: W-H3, ratio: kai-ratio),
      (font: F-HEI, size: zh(-4), weight: W-H4, ratio: fs-ratio),
    )
  } else {
    (
      (font: F-HEI, size: zh(3), weight: W-H1, ratio: sans-r),
      (font: F-HEI, size: zh(4), weight: W-H2, ratio: sans-r),
      (font: F-HEI, size: zh(-4), weight: W-H3, ratio: sans-r),
      (font: F-HEI, size: zh(-4), weight: W-H4, ratio: sans-r),
    )
  }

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
  // footer-style: "file" → 小五黑体文档标题 + 小五楷体“第 x 页 共 x 页”
  //               "gb"   → 国标式：四号半角书宋“— x —”，单页居右、双页居左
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
        align(center)[#text(font: F-HEI, weight: W-LABEL)[#running-title]#h(1em)#text(font: F-KAI, weight: W-BODY)[第#counter(page).display()页　共#counter(page).final().first()页]]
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
      // 一级条目 黑体族中粗；三级条目 宋体族中粗；其余 宋体族常规
      let f = if it.level == 1 { F-HEI } else { F-BODY }
      let w = if it.level == 1 { W-HEAVY } else if it.level == 3 { W-LABEL } else { W-BODY }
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

#if USE-FZ [
正文统一使用小四号方正书宋，大标题使用二号方正小标宋，一级标题使用三号方正兰亭中黑，二级标题使用四号方正黑体，三级标题使用小四号方正楷体，四级标题使用小四号方正仿宋。三级、四级标题中的数字和字母使用 Times New Roman，正文中的数字统一使用方正书宋。
] else [
正文统一使用小四号思源宋体，大标题使用二号思源宋体加粗；一至四级标题均使用思源黑体，依次为三号加粗、四号中粗、小四常规、小四细体。标题中的数字和字母使用 Times New Roman。
]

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