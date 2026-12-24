# typst-writing

[简体中文](README.md) | **English**

> A skill built on Typst: trying to make Typst a document format that works for both AI and people.
> The vision: in certain situations, let `.typ` become the `.docx` of the AI era.

`.docx` runs the office world because anyone can open it, edit it, and send it on — but it is not friendly to AI: binary, layout buried in scattered parameters, one style change rippling across the whole file. Typst keeps content as plain text, folds styles into `set`/`show`, and compiles in milliseconds to seconds — **an AI can read it, edit it, and compile to verify it directly; a human can just as easily read it, edit it, and see the result**.

`typst-writing` distills "writing, laying out, and verifying a document correctly with Typst" into a workflow an AI assistant can load and follow.

## Origin: why this skill exists

In 2026 I wanted to try writing and typesetting documents together with AI. The requirements were modest, yet nothing on the shelf fit:

- **Word doesn't work.** `.docx` is designed for "open it and edit by hand": a binary package with styles scattered across parameters. AI struggles to read it, struggles more to change it, and the result often drifts.
- **HTML doesn't either.** Every time AI hands back a web page, fixing one line or moving one paragraph means going back to it — and when I want to tweak a spot myself, there's no way in.
- **Markdown falls short.** For plain text content it is plenty, but I'm a humanities student: what I actually typeset is course papers, a résumé, and occasionally something a bit more eye-catching — Markdown's expressiveness and styling range can't carry that.

That left LaTeX and Typst. At the end of 2026, I picked Typst: the source is plain text, so AI can read it, edit it, and compile to verify it directly; styles live in the source, so when I want a small tweak I change one line myself instead of going back to AI; its syntax is far gentler than LaTeX and reads close to Markdown, so a non-engineer can pick it up; and CJK line breaking, fonts, math, and tables are supported natively, with compile times in seconds.

So this skill is the result: the pitfalls I hit and the practices that held up, written down once so AI writes by the same workflow, checks against the same standards, and I can take over the editing at any moment. Working for both AI and people — that is what it means.

## What this is

Not a Typst syntax dictionary, but an **executable set of conventions**: semantics before styling, configure Chinese typography before writing, compile after every edit, and compiling successfully is not the same as typesetting correctly (render to PNG and inspect every page before delivery).

This repository follows the `SKILL.md` skill convention. Once installed, when you ask a compatible AI assistant (opencode, etc.) for anything Typst-related, it loads this skill automatically, follows the **task routing table** inside to read the right reference, and uses the bundled scripts to compile and lint.

Scenarios covered: course papers, academic papers, technical reports, theses, magazine-style long reads, slides, résumés, handouts, book chapters; plus Typst syntax lookup, `set`/`show` styling, Chinese typography (CJK fonts, first-line indent, punctuation, GB/T 7714 bibliography, standard formal-document layout), math, tables and figures, page layout, template authoring, Universe package selection, and compile-time debugging.

## What's inside

| Item | Where | Notes |
|---|---|---|
| Main skill file | [`SKILL.md`](SKILL.md) | Five principles, task routing table, minimal starter, three-mode cheat sheet, Chinese typography defaults, fourteen hard rules, six-step workflow, error first-aid table, package selection, pre-delivery checklist |
| Topic references (13) | [`references/`](references/) | From syntax to layout design and debugging; read on demand, not cover to cover |
| Chinese templates (7) | [`assets/templates/`](assets/templates/) | All compile as-is; replace the content and go — including thesis, magazine-style long read, and Swiss-style slides |
| Helper scripts (3) | [`scripts/`](scripts/) | Build/export, pre-compile typography lint, and environment/font checkup |

## Installation

Drop the whole repository into your AI assistant's skills directory; updates come straight from the repo:

```bash
# macOS / Linux: user-level install (available to every project)
git clone https://github.com/MichaelZhouZ-studio/typst-writing.git ~/.config/opencode/skills/typst-writing
```

```powershell
# Windows PowerShell
git clone https://github.com/MichaelZhouZ-studio/typst-writing.git "$env:USERPROFILE\.config\opencode\skills\typst-writing"
```

- **Single project**: clone into `<project>/.opencode/skills/typst-writing`.
- **No git**: click `Code → Download ZIP` on the repo page, rename the extracted folder to `typst-writing`, and place it in the directory above — make sure `SKILL.md` sits right inside it.
- **Update**: `git pull` inside that folder.
- Other assistants that support the `SKILL.md` convention work too — put it in their skills directory (e.g. `~/.claude/skills/` for Claude Code).

## Quick start

Once installed, just describe what you need:

- "Write a Chinese technical report in Typst with a cover, a table of contents, and a GB/T 7714 bibliography."
- "Typeset this material in the standard national-format layout, with `— x —` style page numbers in the footer."
- "The table in my paper breaks across pages — I want the header repeated on every page."
- "This Typst file says `unknown font family`; help me fix it."
- "Run a pre-compile check on this document."

The assistant follows the workflow in `SKILL.md`: set the spec → build the semantic skeleton → configure global styles → fill in content → compile and fix errors → inspect every rendered page → deliver.

**On first use on a device**, the assistant asks once how you would like to be addressed and stores the answer in `preferences.local.json` inside the skill directory (local only, gitignored, never committed). From then on, **every `.typ` created with this skill** — whether from a template or from scratch — fills in `#set document(title: ..., author: ..., description: ..., keywords: ...)`, so the exported PDF shows a title, author, subject and keywords instead of leaving those fields blank. The creator field is written by Typst automatically; the producer field is filled when you compile with `scripts/typst_build.py` (needs PyMuPDF on the machine) and stays blank with a bare `typst compile`. The `author` is the preferred name for personal documents; when the document itself names its author (a paper, a résumé, a piece typeset for someone else, a formal notice issued by an organisation), it is taken from the document content.

### Using the scripts directly (optional)

The scripts work without any AI assistant. They need Python 3.9+ and a local `typst` CLI (if missing, they fall back to the Python package from `pip install typst`).

```bash
# Compile to PDF (same name, .pdf suffix, by default)
python scripts/typst_build.py doc.typ

# Export every page to PNG for visual inspection
python scripts/typst_build.py doc.typ --png --ppi 150

# Export selected pages / custom resolution / recompile on change
python scripts/typst_build.py doc.typ --png --pages 1-3 --ppi 144
python scripts/typst_build.py doc.typ --watch

# Extra font and package directories
python scripts/typst_build.py doc.typ --font-path ./fonts --package-path ./packages
```

```bash
# Pre-compile lint: half-width punctuation, hand-typed numbering, undefined refs,
# backslash paths, unversioned @preview imports, leftover LaTeX/Markdown syntax,
# missing Chinese fonts ...
python scripts/typst_lint.py doc.typ
python scripts/typst_lint.py chapters/*.typ --strict   # treat WARN as failure
python scripts/typst_lint.py doc.typ --no-fonts        # skip font-installation check
```

`typst_build.py` and `typst_lint.py` share exit codes: `0` success / pass, `1` compile failure or ERROR, `2` bad arguments or environment. `typst_doctor.py` is read-only: `0` checkup done / `2` bad arguments. Run it with `python scripts/typst_doctor.py`.

## Typst tutorial

To write your first document, start with the [Typst tutorial](tutorial/typst-tutorial.typ). The tutorial itself is written in Typst — the source is the example. All four parts are complete: Quick start (page size, fonts and sizes, first-line indent, line breaks, heading levels), Basic documents, Academic writing, and the Word → Typst cheat sheet; read them as needed.

> See [03-中文排版](references/03-中文排版.md) §2.1 and §2.7 for the authoritative CJK font and `zh(n)` size mapping; the tutorial's size table comes from §2.7.

## Templates

| Template | Type | Usage | Notes & dependencies |
|---|---|---|---|
| `zh-report.typ` | Technical report | Source Han (commercial-OK): `assets/templates/zh-report.typ` / Classic: `assets/templates/classic/zh-report.typ` | Cover, abstract, TOC (Roman numerals), running header, GB/T 7714 bibliography; dual versions: top-level Source Han (commercial-OK) / classic/ original (local font fallback + Times); needs `refs.bib` |
| `zh-standard.typ` | Standard document | Source Han (commercial-OK): `assets/templates/zh-standard.typ` / Classic: `assets/templates/classic/zh-standard.typ` | Follows the national standard formal-document layout (red-header style cover, 24 mm margins on all sides); level 1–4 heading numbering generated automatically; `footer-style: "file"` (doc title + page X of Y) or `"gb"` (size-four Song, — x —); dual versions: top-level Source Han (commercial-OK, commercial-OK) / classic/ original (personal use); needs `@preview/pointless-size:0.1.2` |
| `zh-paper.typ` | Academic paper | Source Han (commercial-OK): `assets/templates/zh-paper.typ` / Classic: `assets/templates/classic/zh-paper.typ` | Title, authors and affiliations, abstract, keywords, theorem/proof environments, GB/T 7714 bibliography; dual versions: top-level Source Han (commercial-OK) / classic/ original (local font fallback + Times); needs `refs.bib` |
| `zh-thesis.typ` | Degree thesis | Source Han (commercial-OK): `assets/templates/zh-thesis.typ` / Classic: `assets/templates/classic/zh-thesis.typ` | Cover, copyright page, Chinese and English abstracts, TOC, body, acknowledgements, bibliography; dual versions: top-level Source Han (commercial-OK; Serif + Sans mix; Latin letters taken over by Times New Roman) / classic/ original; needs `refs.bib` |
| `zh-magazine.typ` | Magazine-style long read | Source Han (commercial-OK): `assets/templates/zh-magazine.typ` / Classic: `assets/templates/classic/zh-magazine.typ` | A4 portrait, five pages; 5 built-in theme palettes, switch by changing `THEME`; dual versions: top-level Source Han (commercial-OK) / classic/ original; design rules in [12-版式设计](references/12-版式设计.md) |
| `zh-swiss-slides.typ` | Swiss-style slides (16:9) | Source Han (commercial-OK): `assets/templates/zh-swiss-slides.typ` / Classic: `assets/templates/classic/zh-swiss-slides.typ` | 960×540pt, eight pages; 4 single-accent palettes (`ikb` / `lemon` / `lemon-green` / `safety-orange`); single sans-serif family via dual versions: top-level Source Han Sans (commercial-OK) / classic/ LanTing Hei original, square corners, pure color, 16-column grid; rules and S01–S21 skeletons in [12-版式设计](references/12-版式设计.md) |
| `zh-slides.typ` | Slides (16:9) | Source Han (commercial-OK): `assets/templates/zh-slides.typ` / Classic: `assets/templates/classic/zh-slides.typ` | No third-party packages; dual versions: top-level Source Han Sans (commercial-OK) / classic/ FZ LanTing Hei original (+ Arial) |
| `zh-notebook.typ` | Study notebook / lecture notes | Source Han (commercial-OK): `assets/templates/zh-notebook.typ` / Classic: `assets/templates/classic/zh-notebook.typ` | Theorem/definition/proof environments with counters, accent-bar note cards, concept cards, self-review card, chapter openers; 3 themes via `THEME`; dual versions: top-level Source Han / classic/ Founder (ShuSong/HeiTi/KaiTi/XiaoBiaoSong) |
| `zh-timetable.typ` | Timetable / weekly plan (A4 landscape) | Source Han (commercial-OK): `assets/templates/zh-timetable.typ` / Classic: `assets/templates/classic/zh-timetable.typ` | Slot × weekday grid, course-type color cells (lecture/lab/seminar/sport/other), legend row; data-driven `COURSES`/`SLOTS`/`DAYS`; dual versions |
| `zh-social-card.typ` | Social-media cards (3:5) | Source Han (commercial-OK): `assets/templates/zh-social-card.typ` / Classic: `assets/templates/classic/zh-social-card.typ` | Rednote-style knowledge cards: cover (tagline/author pill), numbered title pills, point cards, footer chrome; 3 themes; one card per page, export PNG at `--ppi 150`; dual versions |
| `zh-cv-timeline.typ` | Timeline single-column CV (ATS-friendly) | `assets/templates/zh-cv-timeline.typ` / `assets/templates/classic/zh-cv-timeline.typ` | Date column plus dot nodes; `layout`/`measure` picks timeline or stacked-date fallback by measured width; `ligatures: false` for ATS parsing (former ATS template merged in); seven themes, bilingual |
| `zh-cv-data.typ` | Data-driven two-column CV | `assets/templates/zh-cv-data.typ` / `assets/templates/classic/zh-cv-data.typ` | One `CV` dict + `LAYOUT` section list + theme registry; WCAG AA contrast guard, field/id assertions; `#cv-doc` importable for multiple tailored CVs; seven themes |
| `zh-cv-sidebar.typ` | Colored sidebar two-column CV | `assets/templates/zh-cv-sidebar.typ` / `assets/templates/classic/zh-cv-sidebar.typ` | `page.background` sidebar fill, pure-Typst avatar placeholder, skill chips, dot ratings, grid-based section rules; seven themes |
| `refs.bib` | Sample bibliography | — | One Chinese journal article, one English conference paper, one book, one thesis |

Each template's header comment documents its parameters and required fonts; field-by-field notes and breakdowns live in [`references/10-范例库.md`](references/10-范例库.md), and layout design methods and anti-patterns in [`references/12-版式设计.md`](references/12-版式设计.md).

## Reference documents

| Document | Contents |
|---|---|
| [`01-语言与语法.md`](references/01-语言与语法.md) | Three modes, full markup table, code mode, data types, modules, syntax traps |
| [`02-样式与模板.md`](references/02-样式与模板.md) | set/show, selectors, context, counter/state/query, template functions |
| [`03-中文排版.md`](references/03-中文排版.md) | Fonts, sizes, indentation, punctuation, CJK–Latin mixing, headings, three-line tables, headers and footers |
| [`04-数学公式.md`](references/04-数学公式.md) | Equation syntax, alignment, matrices, numbering, units, symbols |
| [`05-表格图表.md`](references/05-表格图表.md) | table/grid, three-line tables, page breaks, figure, subfigures, captions |
| [`06-页面版式.md`](references/06-页面版式.md) | Pages, headers and footers, covers, TOC, columns, template structure |
| [`07-引用与文献.md`](references/07-引用与文献.md) | label/ref, BibLaTeX, Hayagriva, GB/T 7714, multiple bibliographies |
| [`08-包与生态.md`](references/08-包与生态.md) | Universe, package management, offline use, recommended packages and versions |
| [`09-编译与排错.md`](references/09-编译与排错.md) | CLI, error categories, debugging techniques, layout convergence, HTML export |
| [`10-范例库.md`](references/10-范例库.md) | Complete compilable examples with walkthroughs |
| [`11-写作规范.md`](references/11-写作规范.md) | Structure, headings, figures and tables, numbers, units, punctuation, citations, AI-writing caveats |
| [`12-版式设计.md`](references/12-版式设计.md) | Five-step design process, magazine/Swiss theme tokens, dual-version directories (top-level Source Han commercial-OK / classic/ personal) and font mapping, type scale, measure and leading, 8pt spacing, layout skeletons, anti-patterns, polish and critique, Typst layout pitfalls |
| [`14-简历版式与自适应.md`](references/14-简历版式与自适应.md) | Study breakdown of six Universe CV packages and their source repos, three complementary skeletons sharing a seven-theme registry, `layout`/`measure` adaptation, selection guide and anti-patterns; §7 one-page CV balancing and multi-role config; §8 replicating an existing layout, flow-based body, single-column alignment, Typst pitfalls, multi-version convergence |
| [`13-测验与练习.md`](references/13-测验与练习.md) | Quiz/workbook/exam-prep genre: fill-in blank component, question stems, options layout, answer tables, callout font-slot separation, quiz checklist |
| [`typst-tutorial.typ`](tutorial/typst-tutorial.typ) | Typst beginner tutorial (written in Typst, source is the example): quick start + basic documents + academic writing + Word→Typst cheat sheet (all four parts complete) |

## Repository layout

```text
typst-writing/
├── SKILL.md                  # Main skill file: principles, routing, workflow, checklist
├── README.md                 # Chinese README
├── README.en.md              # English README (this file)
├── LICENSE                   # MIT license + third-party and font notices
├── references/               # 13 topic references
│   ├── 01-语言与语法.md
│   ├── ...
│   └── 12-版式设计.md
├── assets/
│   └── templates/            # 7 Chinese templates + refs.bib
└── scripts/
    ├── typst_build.py        # Compile to PDF / export PNG
    ├── typst_lint.py         # Chinese typography lint
    └── typst_doctor.py       # Environment & font checkup (read-only)
```

## Requirements

- **Typst**: 0.13–0.15; examples verified on 0.15.2. Install the `typst` CLI, or use the Python fallback via `pip install typst`.
- **Python 3.9+**: only needed to run the three scripts in `scripts/`.
- **Fonts**: templates come in two coexisting versions — top-level `assets/templates/` holds the seven Source Han templates (SIL OFL 1.1, commercial-OK), while `assets/templates/classic/` keeps the same seven original Founder/Fangzheng templates (personal use only). Never delete or overwrite the classic/ templates. **Font selection follows the deployment-source decision tree in `SKILL.md` workflow step 0: a long-term local self-use machine defaults to the Founder version; a fresh GitHub deployment first runs `python scripts/typst_doctor.py` to probe fonts and asks about intended use, falling back to Source Han if the matching Founder fonts are absent or commercial use is possible.** If Source Han is missing, install from https://github.com/adobe-fonts/source-han-sans and https://github.com/adobe-fonts/source-han-serif — Noto Sans SC / Noto Serif SC have different family names and cannot substitute. **Install the full Source Han Serif weight set (Regular/Medium/Bold): systems often ship only Heavy(900), which makes body text too black and falls back to WenKai; unzip [09_SourceHanSerifSC.zip](https://github.com/adobe-fonts/source-han-serif/releases), set `TYPST_FONT_PATHS=<font-dir>` before compiling, and check weights with `python scripts/typst_doctor.py`.** See each template header and [03-中文排版](references/03-中文排版.md) §2.1.
- **Network**: the first compile that uses a `@preview` package (such as `pointless-size:0.1.2` for the standard-document template) downloads it; later compiles use the local cache.

## Feedback & contributing

Issues, PRs, and template contributions are welcome: a missing error case in the debugging table, a template that drifts under some font setup, or a `.typ` template you find useful — send it over.

If it helped you get a document typeset right, a Star is the best support.

## License

Original content in this repository (`SKILL.md`, `references/`, the Python scripts, the Typst code in `assets/templates/`, and both READMEs) is released under the [MIT License](LICENSE). Use it, change it, ship it — just keep the copyright notice.

Three boundaries, spelled out in the third-party notices inside [LICENSE](LICENSE):

- **No fonts are bundled.** Templates only name fonts; install them yourself and make sure your license covers your use. Founder (Fangzheng) families are free for personal, non-commercial use under the Founder Home Edition EULA; commercial use needs a purchased license. Founder's official free-for-commercial set covers only the Simplified Chinese 书宋 / 楷体 / 仿宋 / 黑体, while these templates use their GBK variants — confirm with Founder before assuming they are free. 小标宋, 大标宋 and the 兰亭 families are not in that free set. Source Han Serif/Sans are SIL OFL 1.1.
- **Methodology is attributed.** The layout-design reference draws on [guizang-ppt-skill](https://github.com/op7418/guizang-ppt-skill) (AGPL-3.0) and [huashu-design](https://github.com/alchaincyf/huashu-design) (MIT); the thesis template follows the structure of [pkuthss-typst](https://github.com/pku-typst/pkuthss-typst) (MIT). These are methodology- and structure-level references; all code was rewritten in Typst, with no source or prose copied. Chinese terminology follows the [Typst Chinese guide](https://typst.dev/) (MIT). The study-notebook, timetable, and social-card templates draw genre ideas from chengsi, lambda-notes, neat-timetable (AGPL-3.0) and rewind-note at the idea level only; all code is independently written — see the source table in `LICENSE`.
- **Packages are fetched, not vendored.** `@preview` packages such as `pointless-size:0.1.2` (MIT) are downloaded by Typst's package manager on first compile and keep their own licenses.

Provided "as is" under MIT, with no legal advice implied; verify font and third-party licensing before commercial or published use.

### For future maintainers: when the license has to change

Current state: the repository is MIT throughout. The layout methodology in `references/12-版式设计.md`, `zh-magazine.typ` and `zh-swiss-slides.typ` comes from [`guizang-ppt-skill`](https://github.com/op7418/guizang-ppt-skill) (AGPL-3.0), but only the ideas, methods, colour values and layout numbers were taken; the Typst code and Chinese prose are independently written, with no source or prose copied.

The rule in one line: **borrowing ideas needs no license change; borrowing expression does.**

| What you plan to do | License action |
|---|---|
| Tune numbers, palettes, fonts in existing templates; fix bugs | No change |
| Write a new Typst skeleton following guizang's layout ideas | No change |
| Translate or port guizang's HTML/CSS/JS into Typst, section by section | The affected files become AGPL-3.0; if inseparable from the rest, the whole repo becomes AGPL-3.0 |
| Quote long passages of guizang's documentation | Same as above, or rewrite them in your own words |
| Bring in code from `huashu-design` / `pkuthss-typst` (both MIT) | No change, but keep their copyright and license notices |
| Add a third-party template, font or image | Add a row to the source table in `LICENSE`: origin, license, use |

If you do have to change it: ① put the full AGPL-3.0 text at the root (`LICENSE-AGPL`), or describe the split licensing at the top of `LICENSE`; ② add `// SPDX-License-Identifier: AGPL-3.0-or-later` plus the origin to the affected file headers; ③ update the "License" section of the README and the source table in `LICENSE`; ④ state the origin and the license change in the commit message.

Fonts work the same way: templates only name fonts and never ship them. Do **not** commit `.ttf/.otf` files, and do not force-add PDFs that embed Founder fonts (`.gitignore` already excludes `*.pdf`) — that falls under the foundry's licensing, which MIT cannot cover.