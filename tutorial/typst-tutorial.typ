// Typst 入门教程（骨架版）
// 本文件用 Typst 写成：源码即示例；展示语法时一律用 raw（反引号或围栏）包住，不会被执行。
// 基于 https://typst.dev/guide/quick-start.html 与 https://typst.dev/guide/word.html 编写。
// 本阶段仅完成「快速上手」；后三章只保留占位标题，后续阶段补写。

#import "@preview/pointless-size:0.1.2": zh

#set document(title: "Typst 入门教程", author: "typst-writing")
#set page(paper: "a4", margin: 2.5cm)
#set text(
  lang: "zh",
  region: "CN",
  font: ("Source Han Serif", "Source Han Serif SC"),
  size: zh(-4),
)
#set par(first-line-indent: (amount: 2em, all: true))
#set heading(numbering: "1.1")

= Typst 入门教程

这是一份用 Typst 写成的入门教程：你看到的排版效果，就来自这份源文件本身。
示例语法都包在 raw 里，可以放心照抄；本阶段只写完「快速上手」一节。

== 快速上手

先认识一份最小文档的五个设置。把它们写进源文件顶部，后面的正文只管写内容。

```typst
#import "@preview/pointless-size:0.1.2": zh
#set page(paper: "a4", margin: 2.5cm)
#set text(
  lang: "zh",
  region: "CN",
  font: ("Source Han Serif", "Source Han Serif SC"),
  size: zh(-4),
)
#set par(first-line-indent: (amount: 2em, all: true))
```

=== 纸张大小

`#set page(paper: "a4", margin: 2.5cm)` 把纸张设为 A4，四边留白 2.5 厘米。
这是最常用的一组值；想改纸张，只改这一行，不要靠空行或空格去挤版面。

=== 字体与字号

`#set text(...)` 一次配好语言、地区、字体与字号：`lang: "zh"` 与 `region: "CN"` 让断行和标点按中文规则处理；`font` 写成候选列表，Typst 按顺序取第一个已安装的字体；`size: zh(-4)` 表示正文字号为小四。

字号用 `@preview/pointless-size:0.1.2` 的 `zh(n)` 按中文叫法取值，不必自己换算 pt。对应关系如下（取自 [03-中文排版](references/03-中文排版.md) §2.7，已核对包源码）：

#figure(
  table(
    columns: (auto, auto, auto),
    inset: (x: 8pt, y: 5pt),
    stroke: 0.5pt + luma(200),
    table.header([Word 字号], [Typst 写法], [实际大小]),
    [初号], [`zh(0)`], [42 pt],
    [小初], [`zh("-0")`], [36 pt],
    [一号], [`zh(1)`], [26 pt],
    [小一], [`zh(-1)`], [24 pt],
    [二号], [`zh(2)`], [22 pt],
    [小二], [`zh(-2)`], [18 pt],
    [三号], [`zh(3)`], [16 pt],
    [小三], [`zh(-3)`], [15 pt],
    [四号], [`zh(4)`], [14 pt],
    [小四], [`zh(-4)`], [12 pt],
    [五号], [`zh(5)`], [10.5 pt],
    [小五], [`zh(-5)`], [9 pt],
  ),
  caption: [Word 字号与 zh(n) 的对应（来源：03-中文排版 §2.7）],
) <tab:zihao>

如@tab:zihao 所示，负号表示「小几号」；初号是 `zh(0)`，小初是特例，写成 `zh("-0")`。示例正文用小四（12 pt），与 Word 文档的习惯一致。

=== 首行缩进

`#set par(first-line-indent: (amount: 2em, all: true))` 让每段首行缩进两个汉字，`all: true` 连第一段也缩进——Typst 默认首段不缩进，这一项最容易漏。

=== 换行

空一行是分段；同一段内换行，在行尾加一个反斜杠。想空出一段距离，用 `#v(1em)`，不要连续敲回车。

```typst
第一段。

第二段第一行\
第二段第二行（仍属于第二段）。
```

=== 各级标题

标题用等号开头，等号越多层级越深；编号交给 `#set heading(numbering: "1.1")`，不要手打「一、」或「1.1」。

```typst
= 一级标题
== 二级标题
=== 三级标题
```

本教程里「Typst 入门教程」是一级标题，「快速上手」是二级标题，上面各个小节是三级标题——你现在看到的就是它的实际效果。

== 基础文档

*待补*：下一阶段补写基础文档章节（段落、列表、强调、引用等）。

== 学术写作

*待补*：后续阶段补写学术写作章节。

== Word → Typst 对照速查

*待补*：后续阶段补写 Word → Typst 对照速查表。

基于 #link("https://typst.dev/guide/quick-start.html")[Typst 官方快速上手指南] 与 #link("https://typst.dev/guide/word.html")[从 Word 到 Typst 指南] 编写。
