# Arcana Intelligence 论文模板

使用 pdfLaTeX + BibTeX 编译 main.tex。标题、作者、摘要、insights、正文和每篇论文的覆盖设置都放在 main.tex；配色、版式和默认参数都放在 arcana-core.sty。

## 默认值与单篇覆盖

当前尺寸已写为 arcana-core.sty 的默认值，main.tex 中仍保留相同初始值的可编辑覆盖项。修改 main.tex 只影响这篇论文，删去某项覆盖即继承 sty 默认值。修改 sty 则影响未覆盖该项的论文。

| 项目 | 默认值 | main.tex 覆盖方式 |
|---|---|---|
| 正文字号 / 行距 | 10 / 11 pt | `\arcanabodysize{10}{11}` |
| 标题字号 / 行距 | 20 / 23 pt | `\arcanatitlesize{20}{23}` |
| 作者字号 / 行距 | 9.3 / 12 pt | `\arcanaauthorsize{9.3}{12}` |
| 机构字号 / 行距 | 7.5 / 10 pt | `\arcanaaffiliationsize{7.5}{10}` |
| 组织名字号 / 行距 | 13 / 15 pt | `\arcanabrandsize{13}{15}` |
| 组织简介字号 / 行距 | 6 / 7.5 pt | `\arcanataglinesize{6}{7.5}` |
| 按钮字号 / 行距 | 8.5 / 10 pt | `\arcanalinksize{8.5}{10}` |
| 组织 Logo 高度 | 14 mm | `\setlength{\ArcanaBrandLogoHeight}{14mm}` |
| 论文牌高度 | 14 mm | `\setlength{\ArcanaPaperCardHeight}{14mm}` |
| 高校 Logo 高度 | 9 mm | `\setlength{\ArcanaUniversityLogoHeight}{9mm}` |
| 高校 Logo 间距 | 3 mm | `\setlength{\ArcanaUniversityLogoGap}{3mm}` |
| 每行高校 Logo 数量 | 6 | `\universitylogocolumns{6}` |
| 按钮最小宽 / 高 | 20 / 5.7 mm | `\setlength{\ArcanaLinkWidth}{20mm}` / `\setlength{\ArcanaLinkHeight}{5.7mm}` |
| 按钮间距 | 6 mm | `\setlength{\ArcanaLinkGap}{6mm}` |

组织标识与牌注栏宽度可用 `\ArcanaBrandWidth`（70mm）和 `\ArcanaCardNoteWidth`（54mm）调整。这两项用于给牌旁说明分配横向空间，不改变 Logo 或文字大小。

## 示例标题与牌名关系

**Magi: Multi-Concept Personalized Vision-Language Model**

Magi 取自 **Magi**cian 的开头，与 I · The Magician 对应；这是命名示例，不把 Magi 强行解释为论文标题的首字母缩写。牌面保留编号 I、无限符号、权杖和桌台，用人物、猫、杯子表示多个个人概念，用书页上的眼睛和对话框呼应视觉与语言。概念图形只是示意，不代表论文中的实验对象。

```latex
\title{Magi: Multi-Concept Personalized\\Vision-Language Model}
\papercard{figures/paper-card.pdf}
\papercardnote{Magi}{I --- The Magician}{%
  Magi from Magician}
```

三项牌注参数依次为文章名、原牌名与编号、简短命名关系。第一项加粗放在第一行，后两项合在同一行小字中，与左上角的组织名和简介对应。说明显示在右上角牌的左边；不写 papercardnote 则不显示。以后可使用截词、近音、元音/辅音简化等方式命名，但应在这里说明实际关系。

组织 Logo 与名称保持左上角；论文牌保持右上角；日期在作者、机构和高校 Logo 下方。默认不显示 preprint 标签。高校 Logo 为占位 PDF，请替换实际文件。所有入包图片均为 PDF；paper-card.pdf 内嵌生成图像，并非矢量图。

## 首页 Insights 与第二页目录

```latex
\begin{insights}
  \insight{发现标题。}{结论和支持证据。}{sec:research}
\end{insights}
\ArcanaContents
```

第三个参数为正文 label，生成可点击章节引用。示例内容是写作占位，未将原 MC-LLaVA 论文正文和实验迁入此模板。保持首页内容在一页内，则目录在第二页、正文从第三页开始。目录由章节自动生成，需要重复编译。

资源按钮：`\arcanalink[https://your-project.example]{Project}`。匿名模式：`\usepackage[anonymous]{arcana-core}`。正文参考文献为 references.bib，样式为 unsrtnat.bst。组织徽标是参考图的矢量改绘，授权说明见 LICENSE 和 THIRD_PARTY_NOTICES.md。

边框和分隔线使用微型传统牌背图标（双线牌框与菱形纹），定义在 arcana-core.sty 的 `\ArcanaCardOrnament`。

Logo 和论文牌的默认高度及 main.tex 覆盖值均为 14mm。Insights 使用独立浅亮紫底 `ArcanaInsightPaper`（F2EEF8），边框 `ArcanaInsightRule`（9885B3），标题及序号 `ArcanaInsightAccent`（807093）；不改标题框配色。

正文与摘要按 NeurIPS 2026 Formatting Instructions 设为 10pt / 11pt（参考：https://www.overleaf.com/latex/templates/formatting-instructions-for-neurips-2026/bjdwqfdkyftc.pdf ）。这只对齐字号、行距和现有 Times 字体，不更换本模板的品牌页或页面尺寸。按钮改为 8.5pt / 10pt、最小 20 × 5.7 mm；Insights 使用低饱和浅紫色。

边框已加深：标题外框 0.54pt、内框 0.30pt，按钮框 0.54pt，Insights 框 0.48pt（均比前版增加 20%）。标题边框色为 ArcanaFrame（A49DB4），Insights 边框为 ArcanaInsightRule（9885B3）。
