// Typst 入门教程（骨架版）
// 本文件用 Typst 写成：源码即示例；展示语法时一律用 raw（反引号或围栏）包住，不会被执行。
// 基于 https://typst.dev/guide/quick-start.html 与 https://typst.dev/guide/word.html 编写。
// 已完成「快速上手」「基础文档」「学术写作」三章；「Word → Typst 对照速查」仍为占位，后续阶段补写。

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
示例语法都包在 raw 里，可以放心照抄；目前已完成「快速上手」「基础文档」与「学术写作」三节。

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

学术文档比普通文档多三样东西：文内交叉引用、参考文献与脚注、数学公式。下面分「通用基础」「理工类」「人文社科类」三组说明。示例仍全部放在 raw 里：本教程没有附带真实文献库，因此不会真的加载任何文献文件。

=== 通用基础

==== 交叉引用：label 与 @

用途：给标题、图表、公式打标签，正文引用时由 Typst 自动填编号，增删章节或图表后编号与页码会跟着更新，不必手改。

```typst
= 引言 <sec:intro>

如@sec:intro 所述，方法见下页。

#figure(
  table(columns: 2, table.header([指标], [数值]), [返工率], [低]),
  caption: [实验结果],
) <tab:result>

由@tab:result 可见指标改善。
```

注意：标签写在对象后面，形如 `<sec:intro>`（标题）、`<tab:result>`（表格）、`<fig:...>`（图片）、`<eq:...>`（公式）；引用写 `@标签`。编号与前缀（「图」「表」「式」等）由 Typst 按元素类型和语言自动生成，不要手写「图 1」「第 2 节」。引用标记后面要跟空格或标点；若紧跟汉字，Typst 会把汉字并进标签名，导致 `label does not exist`。标签不存在也报同样的错，先打标签再引用。

==== 脚注

用途：补充出处或说明，又不打断正文。

```typst
这一结论已有研究支持#footnote[张三：《标题》，北京：某出版社，2024 年，第 12 页。]。
```

注意：脚注写在被注释文字之后，用 `#footnote[...]`；序号自动编号。长篇论文若引用很多，优先用下面的文献表，脚注只放简短说明。

==== 参考文献与引文

用途：集中管理文献，正文引用、文末自动生成参考文献表。文献存成单独的 `refs.bib`（BibTeX）或 `refs.yml`（Hayagriva），条目形如：

```typst
// refs.bib 里的一条（示意；本教程没有真实文件）
// @article{zhang2024typst,
//   author  = {张三 and 李四},
//   title   = {基于 Typst 的中文排版方法},
//   journal = {排版技术},
//   year    = {2024},
//   language = {zh},
// }
```

正文引用与生成文献表（语法示意，放在 raw 内不会执行）：

```typst
顺序编码：国内研究[#cite(<zhang2024typst>)]表明……
著者-年份：张三等[@zhang2024typst]指出……

#bibliography("refs.bib", style: "gb-7714-2015-numeric", title: [参考文献])
```

注意：`@键` 是 `#cite(<键>)` 的简写；中文文献在 `.bib` 里加 `language = {zh}`，样式才会正确显示「等」而不是「et al.」。文献表标题默认是英文，中文文档要显式写 `title: [参考文献]`。`style` 取 CSL 样式名（如 `gb-7714-2015-numeric`、`apa`、`ieee`、`chicago-author-date`），去掉 `.csl` 后缀即可；默认只列出正文引用过的文献，要全列加 `full: true`。文献库的路径必须真实存在且用正斜杠，本教程未附带，所以这里只展示语法，不会执行。

=== 理工类写作

==== 行内公式与独立公式

用途：行内公式夹在文字中，独立公式独占一行并居中。规则：`$` 与内容紧贴是行内，两边留空格是独立。

```typst
质能方程 $E = m c^2$ 写在行内。

$ E = m c^2 $
```

注意：独立公式默认不编号，编号见下文。公式里的 `sin`、`lim` 等函数名自动排成正体，普通字母按变量排成斜体。

==== 上下标、分式、根号、求和与积分

```typst
$x^2$ 上标，$x_1$ 下标，$x_(i+1)$ 多字符下标要括号。
$ (a+b)/2 $ 分式，$sqrt(x)$ 平方根，$root(3, x)$ 三次根。
$ sum_(i=1)^n i = (n(n+1))/2 $ 求和。
$ integral_0^1 x^2 dif x = 1/3 $ 积分。
```

注意：`x_12` 会被读成 `x_1` 后面跟一个 2，多字符上下标一律加括号。`dif` 是正体微分符号，别写成 `d x`（会变成两个斜体变量）。行内分式用 `/` 更紧凑，不用 `frac`。

==== 矩阵与多行对齐

```typst
$ mat(1, 2; 3, 4) $              // 分号换行、逗号分列
$ mat(delim: "[", 1, 0; 0, 1) $  // 方括号矩阵

$ a &= b + c \
    &= d + e $                   // & 对齐、\ 换行
```

注意：矩阵用 `mat(...)`，`;` 分行、`,` 分列，`delim` 换括号样式。多行公式用 `&` 标对齐点、`\` 换行，不要把长公式硬塞进行内。

==== 公式编号与引用

```typst
#set math.equation(numbering: "(1)")

$ E = m c^2 $ <eq:energy>

由@eq:energy 可知……
```

注意：只有独立公式会编号；标签 `<eq:...>` 打在公式后，正文用 `@eq:...` 引用。要按章编号可用 `numbering: "(1.1)"` 或函数形式；仓库 `assets/templates/zh-thesis.typ` 有按章编号的实例（读取 `counter(heading)` 取章号），属进阶写法，这里不展开。

=== 人文社科类写作

==== 引文与注释体例

用途：社科论文常要区分直接引用（逐字照录、标页码）与间接引用（转述、标出处），并统一全篇体例。

```typst
张三指出「排版是思想的容器」#footnote[张三：《标题》，北京：某出版社，2024 年，第 12 页。]。
另有研究从制度角度解释了这一现象[@zhang2024typst]。
```

注意：直接引用用引号照录原文，并在脚注里标页码；间接引用用 `@键` 指向文献表。全篇只选一种体例——顺序编码（数字编号）或著者-出版年，不要混用；同一文献的多次引用复用同一个键。

==== 文献列表与体例切换

用途：文末生成规范文献表；不同学科与期刊要求不同样式，由 CSL 样式统一控制，不必逐条手改格式。

```typst
// 国标顺序编码制（中文论文常用）
#bibliography("refs.bib", style: "gb-7714-2015-numeric", title: [参考文献])

// 著者-出版年制（社科常用）
#bibliography("refs.bib", style: "gb-7714-2015-author-date", title: [参考文献])

// 其他学科可选：apa / chicago-author-date / mla / ieee / vancouver
```

注意：样式名来自 CSL，去掉 `.csl` 后缀即可；中文文献记得在 `.bib` 里写 `language = {zh}`。文献类型标识（[J] 期刊、[M] 专著、[D] 学位论文等）由样式自动添加，不用手打。上面的 `bibliography` 只是语法示意，本教程没有真实 `refs.bib`，不会执行。

== Word → Typst 对照速查

*待补*：后续阶段补写 Word → Typst 对照速查表。

基于 #link("https://typst.dev/guide/quick-start.html")[Typst 官方快速上手指南] 与 #link("https://typst.dev/guide/word.html")[从 Word 到 Typst 指南] 编写。
