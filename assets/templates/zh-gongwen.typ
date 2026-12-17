// ============================================================
// 中文公文式写作模板（党政机关公文 · v4 定稿）
// 版式参考 GB/T 9704—2012《党政机关公文格式》，字号按需求设定：
//   正文      小四 方正书宋（固定行距 28 磅，段间也落在同一网格）
//   主送机关  同正文字号 方正书宋（顶格）
//   大标题    二号 方正小标宋（回行时词意完整，不加标点）
//   一级标题  三号 方正兰亭中黑简体  一、
//   二级标题  四号 方正黑体          （一）
//   三级标题  小四 方正楷体          1.      （数字用 Times New Roman）
//   四级标题  小四 方正仿宋          （1）   （数字用 Times New Roman）
//   落款      同正文字号 方正仿宋（数字用 Times New Roman；正文下空一行，
//             成文日期右空四字，署名以日期为准居中）
//   封面仿宋数字（发文字号、日期）同样使用 Times New Roman
//   目录      一级条目 方正黑体；三级条目 方正楷体；其余 方正书宋
//   页码      两种样式，见下面的 footer-style 参数
//
// 用法：
//   #show: gongwen.with(
//     title: [标题#linebreak()第二行],
//     doc-title: "标题纯文本（不含换行，用于页脚和文档属性）", // 省略时取 title
//     issuer: "××市人民政府文件",      // 版头，none 则隐藏
//     doc-number: "×政发〔2026〕12号", // 发文字号，none 则隐藏
//     recipient: "各区县人民政府：",     // 主送机关，none 则隐藏
//     signer: "××市人民政府",          // 落款机关
//     date: "2026年12月16日",           // 成文日期
//     toc: true,                        // true：封面 + 目录；false：纯公文连续排版
//     body-size: zh(-4),                // 小四；改 zh(3) 回标准三号正文
//     line-height: 28pt,                // 固定行距，正文与标题都落在同一基线网格
//     footer-style: "file",             // "file"：小五黑体文档标题 + 小五楷体第x页 共x页
//                                       // "gb"  ：GB/T 式四号书宋 — x —（单页右、双页左）
//   )
//   页脚样式每次新建文档时先问用户要哪一种，再填 footer-style。
//   然后正文用 = / == / === / ==== 表示一至四级标题。
//   各标题的文字可直接写中文或数字/字母，数字与字母会自动用 Times New Roman。
//   标题缩进：一至四级标题统一左空二字（方案 A），回行顶格。
//
// 页面：A4，上下左右页边距均为 24mm（2.4cm，参考 Word 默认版式）。
// 已知偏差：两级标题直接相邻（中间没有正文）时，基线间距取决于后一个标题：
//   后一个为一级（三号）31.72pt、二级（四号）30.22pt、四级（小四仿宋）28.23pt，
//   后一个为三级（小四楷体）时 28.00pt。其余所有行（正文、标题、段落、落款）基线间距均为 28pt。
//
// 需要的字体（缺字体会自动回退到系统字体，版式会略有偏移）：
//   方正书宋 FZShuSong-Z01、方正小标宋 FZXiaoBiaoSong-B05、
//   方正兰亭中黑 FZLanTingHeiS-DB-GB、方正黑体 FZHei-B01、
//   方正楷体 FZKai-Z03、方正仿宋 FZFangSong-Z02、Times New Roman
//
// 编译：typst compile zh-gongwen.typ
// 依赖：@preview/pointless-size:0.1.2
// ============================================================

#import "@preview/pointless-size:0.1.2": zh

// ---------- 层次序数：一、/（一）/1./（1） ----------
#let gw-numbering(..nums) = {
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

#let gongwen(
  title: [关于进一步规范全市党政机关#linebreak()公文写作与排版工作的通知],
  doc-title: none, // 页脚与文档属性用的标题纯文本（不含换行）；none 时取 title
  issuer: "××市人民政府文件",
  doc-number: "×政发〔2026〕12号",
  recipient: "各区县人民政府，市政府各部门：",
  signer: "××市人民政府",
  date: "2026年12月16日",
  body-size: zh(-4),
  line-height: 28pt,
  toc: true,
  footer-style: "file",
  body,
) = {
  let running-title = if doc-title != none { doc-title } else { title }
  set document(title: running-title, author: signer)

  let hb = ss-ratio * body-size  // 正文行高
  let fs = ("FZFangSong-Z02", "FangSong")
  let latin = (name: "Times New Roman", covers: "latin-in-cjk")
  let fs-latin = (latin, "FZFangSong-Z02", "FangSong") // 仿宋汉字 + Times New Roman 数字/字母
  let kai-latin = (latin, "FZKai-Z03", "KaiTi")        // 楷体汉字 + Times New Roman 数字/字母
  let lt-latin = (latin, "FZLanTingHeiS-DB-GB", "FZHei-B01", "SimHei") // 兰亭中黑汉字 + TNR
  let hei-latin = (latin, "FZHei-B01", "SimHei")       // 黑体汉字 + Times New Roman 数字/字母

  // 各级标题：字体、字号、行高系数（一级三号、二级四号、三级和四级小四；数字与字母均用 TNR）
  let heading-defs = (
    (font: lt-latin, size: zh(3), ratio: lt-ratio),      // 一级 三号 方正兰亭中黑
    (font: hei-latin, size: zh(4), ratio: hei-ratio),    // 二级 四号 方正黑体
    (font: kai-latin, size: zh(-4), ratio: kai-ratio),   // 三级 小四 方正楷体
    (font: fs-latin, size: zh(-4), ratio: fs-ratio),     // 四级 小四 方正仿宋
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
    font: ("FZShuSong-Z01", "SimSun"),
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
  set heading(numbering: gw-numbering)
  show heading: it => {
    let d = heading-defs.at(calc.min(it.level, 4) - 1)
    let hh = d.ratio * d.size
    let nums = counter(heading).at(it.location())
    let num = if it.numbering != none { gw-numbering(..nums) } else { none }
    block(
      above: line-height - hh, // 上一行基线 → 本行基线 = 28pt
      below: line-height - hb, // 本行基线 → 下一行基线 = 28pt
      width: 100%,
    )[
      #set par(leading: line-height - hh, first-line-indent: 0pt, justify: false)
      #h(2 * body-size) // 方案 A：各标题统一左空二字
      #text(font: d.font, size: d.size, weight: "regular")[#num#it.body]
    ]
  }

  // ---------- 页脚 ----------
  // footer-style: "file" → 小五黑体文档标题 + 小五楷体“第 x 页 共 x 页”
  //               "gb"   → GB/T 9704：四号半角书宋“— x —”，单页居右、双页居左
  set page(footer: context {
    let hide = toc and here().page() == 1 // 有封面时首页不排页码
    if not hide {
      if footer-style == "gb" {
        set text(font: ("FZShuSong-Z01", "SimSun"), size: zh(4))
        let num = [—#counter(page).display()—]
        if calc.odd(here().page()) {
          align(right)[#num#h(1em)]
        } else {
          align(left)[#h(1em)#num]
        }
      } else {
        set text(size: zh(-5))
        align(center)[#text(font: ("FZHei-B01", "SimHei"))[#running-title]#h(1em)#text(font: ("FZKai-Z03", "KaiTi"))[第#counter(page).display()页　共#counter(page).final().first()页]]
      }
    }
  })

  // ---------- 封面：版头 + 标题 ----------
  v(18mm)
  if issuer != none {
    align(center)[
      #text(font: ("FZXiaoBiaoSong-B05", "SimSun"), size: zh(0), fill: rgb("#d40000"))[#issuer]
    ]
    v(6mm)
  }
  if doc-number != none {
    align(center)[
      #text(font: fs-latin, size: zh(3))[#doc-number]
    ]
    v(3mm)
    line(length: 100%, stroke: 1pt + rgb("#d40000"))
  }

  v(26mm)
  align(center)[
    // 大标题两行之间拉开：基线间距约为字号的 1.87 倍（≈ Word 1.5 倍行距）
    #set par(leading: 0.97em, first-line-indent: 0pt)
    #text(font: ("FZXiaoBiaoSong-B05", "SimSun"), size: zh(2), weight: "regular")[#title]
  ]
  v(line-height)

  if toc {
    v(1fr)
    align(center)[
      #text(font: fs-latin, size: zh(3))[#signer]
      #linebreak()
      #text(font: fs-latin, size: zh(3))[#date]
    ]
    v(6mm)

    // ---------- 目录 ----------
    pagebreak()
    align(center)[
      #text(font: ("FZXiaoBiaoSong-B05", "SimSun"), size: zh(2))[目　录]
    ]
    v(4mm)
    // 目录行距：正文小四时取 24pt 基线间距（约 1.5 倍），一级条目上下再多留一点
    show outline.entry: set block(above: 13.6pt, below: 13.6pt)
    show outline.entry.where(level: 1): set block(above: 24pt, below: 13.6pt)
    show outline.entry: it => {
      // 一级条目 方正黑体；三级条目 方正楷体；其余 方正书宋
      let f = if it.level == 1 {
        ("FZHei-B01", "SimHei")
      } else if it.level == 3 {
        ("FZKai-Z03", "KaiTi")
      } else {
        ("FZShuSong-Z01", "SimSun")
      }
      link(it.element.location(), text(font: f, it.indented(it.prefix(), it.inner(), gap: 0pt)))
    }
    outline(title: none, depth: 3)
    pagebreak()
  }

  // ---------- 主送机关 ----------
  // 顶格编排，字号与正文一致（正文用小四时，主送机关也用小四书宋）。
  if recipient != none {
    set par(first-line-indent: 0pt)
    text(size: body-size)[#recipient]
    parbreak()
  }

  // ---------- 正文 ----------
  body

  // ---------- 落款 ----------
  // GB/T 9704：正文下空一行，成文日期右空四字，署名以日期为准居中。
  // 字号随正文字号，改用仿宋（数字用 Times New Roman），以便与书宋正文区分。
  let hl = fs-ratio * body-size
  block(above: 2 * line-height - hl, breakable: false, width: 100%)[
    #context {
      let sg = text(font: fs-latin, size: body-size)[#signer]
      let dt = text(font: fs-latin, size: body-size)[#date]
      let w = calc.max(measure(sg).width, measure(dt).width)
      let inset-r = 4 * body-size // 成文日期右空四字（按正文字号）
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

#show: gongwen.with(
  title: [关于进一步规范全市党政机关#linebreak()公文写作与排版工作的通知],
  doc-title: "关于进一步规范全市党政机关公文写作与排版工作的通知",
  issuer: "××市人民政府文件",
  doc-number: "×政发〔2026〕12号",
  recipient: "各区县人民政府，市政府各部门：",
  signer: "××市人民政府",
  date: "2026年12月16日",
)

= 总体要求

为深入贯彻落实《党政机关公文处理工作条例》，进一步提高全市党政机关公文质量，现就规范公文写作与排版有关事项通知如下。

== 指导思想

坚持以习近平新时代中国特色社会主义思想为指导，把规范公文格式作为改进工作作风、提高行政效能的重要抓手，推动公文处理工作制度化、规范化、科学化。

== 工作目标

到2027年底，全市各级机关公文格式合格率达到98%以上，公文平均办理时限压减20%，形成统一规范、务实高效的公文运行机制。

= 主要任务

== 规范版式

=== 统一字体字号

公文正文统一使用小四号方正书宋，大标题使用二号方正小标宋，一级标题使用三号方正兰亭中黑，二级标题使用四号方正黑体，三级标题使用小四号方正楷体，四级标题使用小四号方正仿宋。三级、四级标题中的数字和字母使用 Times New Roman，正文中的数字统一使用方正书宋。

==== 正文排版

正文每段首行缩进两字，回行顶格；行距固定为28磅；页边距上下左右均为24毫米（2.4厘米）。正文中的数字、年份、日期使用阿拉伯数字，年份应标全称，月、日不编虚位。

==== 标题排版

标题居中排布，回行时做到词意完整、排列对称、长短适宜，一般使用梯形或菱形；标题不加标点，不使用黑体、楷体代替小标宋。

=== 统一编号

文中结构层次序数依次使用“一、”“（一）”“1.”“（1）”，分别对应一至四级标题。不得跳级使用，不得混用字体。

== 规范引用

引用公文应当先引标题，后引发文字号。引用外文应当注明中文含义。使用非规范简称时，应当在首次出现时说明，并在全文保持一致。

= 工作要求

== 加强组织领导

各单位要把公文规范化建设摆上重要议事日程，明确分管负责同志和具体承办人员，健全审核、签发、归档机制，确保各项要求落到实处。

== 强化监督检查

市政府办公室将定期开展公文格式抽查，对格式不规范、要素不完整、报送不及时的单位进行通报，并纳入年度政务公开工作考核。

== 做好宣传培训

各单位要结合实际开展公文写作培训，切实提高干部的文字综合能力。

请各单位于2027年1月31日前将贯彻落实情况书面报送市政府办公室。
