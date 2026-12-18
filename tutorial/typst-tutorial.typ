// Typst 入门教程（骨架版）
// 本文件用 Typst 写成：源码即示例；展示语法时一律用 raw（反引号或围栏）包住，不会被执行。
// 基于 https://typst.dev/guide/quick-start.html 与 https://typst.dev/guide/word.html 编写。
// 已完成「快速上手」「基础文档」两章；「学术写作」「Word → Typst 对照速查」仍为占位，后续阶段补写。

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
示例语法都包在 raw 里，可以放心照抄；目前已完成「快速上手」与「基础文档」两节。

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

一页正式文档离不开这几样东西：强调过的词句、页眉页脚、列表、表格和图片。下面逐个看最小写法。

=== 字形与强调

用途：在正文里标出术语、重点或已作废的内容。Typst 用 `*...*` 加粗、`_..._` 倾斜，`#underline[...]` 加下划线，`#strike[...]` 加删除线；行内代码片段用反引号包住。

```typst
这是*加粗*文字，这是_斜体_文字。
这是#underline[下划线]文字，这是#strike[删除线]文字。
术语 `font` 用行内代码表示。
```

注意：Markdown 式双星号粗体在 Typst 里不会生效，请写单星号。中文里的破折号和省略号直接输入 `——` 与 `……`，不用连字符拼。倾斜对汉字是机械倾斜，正式文档更常用加粗或换字体表达强调（见 [03-中文排版](references/03-中文排版.md) §2.5）。

=== 页眉与页脚

用途：在每页固定位置放文档名、页码等重复信息。写法与仓库模板一致：用 `#set page(...)` 配 `header` / `footer`，页码靠 `counter(page)`，读取页码时要写 `context`。

```typst
#set page(
  paper: "a4",
  margin: 2.5cm,
  header: [Typst 入门教程 · 基础文档],
  footer: context [
    第 #counter(page).display() 页 / 共 #counter(page).final().first() 页
  ],
)
```

注意：页码交给计数器，不要手打「第 1 页」；`header` 与 `footer` 是页面设置的一部分，写在文件顶部即可全局生效。若页眉要显示「当前章标题」，模板 `assets/templates/zh-report.typ` 用了 `context` 加 `query(heading.where(level: 1))`，属于进阶写法，这里不展开。

=== 列表

用途：并列信息用无序列表，步骤用有序列表。无序项以 `-` 开头，有序项以 `+` 开头，Typst 会自动编号。

```typst
- 纸张设为 A4
- 正文用小四字号
  - 段首缩进两字

+ 先写语义骨架
+ 再配全局样式
```

注意：有序列表不要手打 `1.`；嵌套项缩进两格；术语解释可用 `/ 术语：解释` 的术语表写法。

=== 简单表格

用途：少量结构化数据用 `table(...)` 排版，配合 `figure` 加题注并打标签，正文就能引用。

```typst
#figure(
  table(
    columns: (auto, 1fr),
    table.header([项目], [取值]),
    [纸张], [A4],
    [正文字号], [小四 12 pt],
  ),
  caption: [示例表格],
) <tab:demo>
```

注意：表格用 `table(...)`，不要用 Markdown 管道表；`columns` 里 `auto` 表示按内容宽度、`1fr` 表示占剩余宽度；表题在上由 `figure` 的 `caption` 生成，打上标签后可在正文引用。本教程「快速上手」里的字号对照表就是同一套写法。

=== 图片插入

用途：把外部图片放进文档并加题注。写法同样用 `figure` 包住 `image(...)`。

```typst
#figure(
  image("figures/diagram.png", width: 80%),
  caption: [系统结构示意图],
) <fig:diagram>
```

注意：路径相对 `.typ` 文件，一律用正斜杠 `/`；文件不存在会报 `file not found`，上面的路径只是语法示例，实际使用时替换成自己的图片路径。本教程没有附带真实图片资源，因此示例只放在 raw 里展示、不会真的加载。图题写在下方，打上标签后可在正文引用。

== 学术写作

*待补*：后续阶段补写学术写作章节。

== Word → Typst 对照速查

*待补*：后续阶段补写 Word → Typst 对照速查表。

基于 #link("https://typst.dev/guide/quick-start.html")[Typst 官方快速上手指南] 与 #link("https://typst.dev/guide/word.html")[从 Word 到 Typst 指南] 编写。
