# Arcana Intelligence 论文模板

打开 [main.pdf](main.pdf) 查看两页示例。写新论文时，先改 [main.tex](main.tex) 中的资料和正文。配色、字号、页眉和署名规则集中在 [arcana-core.sty](arcana-core.sty)。

Magi 是排版示例。作者、机构、邮箱和项目链接都是占位内容。示例表格用两组假设回答演示计分方法，没有报告模型实验结果。

## 编译

在项目根目录运行以下命令。内置的项目配置使用 pdfLaTeX 和 BibTeX。

~~~bash
latexmk -pdf main.tex
~~~

也可以把源码 ZIP 导入 Overleaf，主文件选 main.tex，编译器选 pdfLaTeX。手工编译时按顺序运行以下命令。

~~~bash
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
~~~

完整版 TeX Live 自带所用宏包。使用精简安装时，请留意 XCharter、mathpazo、zlmtt、microtype、tcolorbox、TikZ、titlesec、needspace、fancyhdr、lastpage、caption、colortbl 和 natbib 等依赖。

## 改成自己的文章

1. 替换标题、页眉短标题、论文状态和日期。删除 `\paperstatus` 一行即可去掉 Sample manuscript。标题中的 `\papername` 用于突出项目简称，双反斜杠指定换行，也可以让标题自动换行。
2. 填写作者、所属机构、角色和通讯邮箱。同步更新 `\hypersetup` 中的 PDF 标题、主题与作者。
3. 替换摘要、核心结论、关键词和资源链接。将 example.org 换成真实地址，或删除整组 `\projectlinks`。`Project`、`GitHub`、`Hugging Face` 会显示为带图标的文字链接。请保留名称的大小写和空格。也可以沿用 `Code` 和 `Data` 的通用图标。
4. 在 `\maketitle` 之后写正文。把文献加入 [references.bib](references.bib)，用 `\cite{文献键}` 引用。
5. 替换示例图表及其文字。示例中的人物、猫和杯子都是 [TikZ 源码](figures/binding-example.tex)，也可直接换成 `\includegraphics` 命令引入自己的图片。

## 摘要后的 Key Insights

在 [main.tex](main.tex) 的 `\abstracttext` 和 `\keywords` 之间，每条结论写一个 `\keyinsight`。建议写 1 至 4 条，用 `\textbf` 加粗重点。模板会自动编号，长句换行后与第一行文字对齐。

~~~latex
\keyinsight{\textbf{The same test image} calls for a different answer when the owners trade mugs.}
\keyinsight{\textbf{Always choosing the same mug} gets half the questions right and every pair wrong.}
\keyinsight{\textbf{A tie at 50\%} on individual questions hides a 50-point gap in paired accuracy.}
~~~

只有一条时标题自动改为 Key Insight。删除或注释掉全部 `\keyinsight` 行，就会一并隐藏标题、分隔线和留白。

## 署名和机构

作者按输入顺序连续排版，每个姓名和它的上标保持在同一行。下面按编号列出机构，同一机构只需定义一次。共同贡献、项目负责人和通讯作者的说明另占一行，通讯邮箱在首页页脚。

~~~latex
\ArcanaInstitution{uni}{University One}
\ArcanaInstitution{lab}{Research Laboratory, University Two}
\author{%
  \ArcanaAuthor[\equalcontrib]{Alice Researcher}{uni,lab}%
  \ArcanaAuthor[\equalcontrib]{Bob Researcher}{lab}%
  \ArcanaAuthor[\projlead\corresponding]{Carol Researcher}{uni}%
}
\correspondence{Carol Researcher\enspace\href{mailto:carol@example.org}{carol@example.org}}
~~~

用简短的英文键名指代机构。机构按首次出现在作者名单中的顺序编号，未引用的机构不显示。上例中 Alice 的上标为 1,2，Bob 为 2，Carol 为 1。重排作者时会自动更新编号。机构全称可以包含逗号。若想让十几家机构集中在两三行，建议使用可辨认的缩写。

角色标记放在姓名前的方括号内，可以连用或省略。星号表示共同贡献，菱形表示项目负责人，剑号表示通讯作者。只会列出实际用到的标记。

当作者超过 12 位时，模板自动收紧署名区的字号和间距，正文尺寸保持不变。取消 main.tex 中下面一行的注释，可以试排 [42 位虚构作者与 18 家机构](examples/large-team.tex)。

~~~latex
\input{examples/large-team}
~~~

若沿用旧版源码，直接写在作者后的机构全称会自动汇总。旧的固定列数设置不再生效。手动指定上标的写法也可继续使用。

~~~latex
\author{Alice\textsuperscript{1,2}\quad Bob\textsuperscript{2}\corresponding}
\affiliations{\textsuperscript{1}University One\quad
              \textsuperscript{2}University Two}
~~~

[带校徽的整页示例](preview/large-team-logos.png) 使用同一份 42 人名单。要复现这版，在 main.tex 中只启用下面这一行，保留无校徽示例的注释。

~~~latex
\input{examples/large-team-logos}
~~~

18 组校徽与校名按照机构编号排成三行，放在角色说明和摘要之间。名单与隶属关系均为虚构，仅用于检查排版。各校标志的来源见 [校徽清单](logos/sample/README.md)。两个多人示例共用 [作者名单](examples/team-authors.tex)。

校徽栏默认关闭。替换 logos/universities/ 中的占位 PDF 后，取消 main.tex 中整段 `\universitylogos` 的注释。按机构编号排列校徽，若有 18 家机构，可用 `\universitylogocolumns{9}` 排成两行。

## 配色和版式

使用 A4 单栏，正文宽 164 mm。参考 [Rongsheng Wang 的 Arxiv-Template](https://github.com/WangRongsheng/Arxiv-Template) 的[字体配置](https://github.com/WangRongsheng/Arxiv-Template/blob/main/mystyle.cls)，正文和标题使用 XCharter，数学公式使用 Pazo，等宽字体使用缩放至 110% 的 Latin Modern Mono。

在 main.tex 开头选择下面一行加载样式。

~~~latex
\usepackage{arcana-core}               % 浅紫底，近黑粗体标题，深紫色简称
\usepackage[lavender]{arcana-core}     % 加深首页的淡紫底色
\usepackage[monochrome]{arcana-core}   % 文字、线条与示例 TikZ 图使用灰阶
\usepackage[anonymous]{arcana-core}    % 隐藏署名、机构和可识别的首页资料
~~~

匿名模式会隐藏徽标、牌面、作者、机构、校徽、资源链接和通讯信息，并清除 PDF 的作者、主题和关键词字段。标题、页眉短标题、正文、文件名和插图仍由作者自行检查。灰阶模式保留外部 PDF 图片的原色，如需纯黑白，请使用灰阶图或在打印时选择黑白。

首页左上角为 Arcana 徽标，魔术师牌在日期右侧。Magi 取自 Magician 的开头。标题始终使用整行宽度。删除 `\papercard` 一行可移除纸牌。删除 `\arcanalogo` 行会恢复默认徽标，使用 `\arcanalogo{}` 可隐藏它。

| 调整项目 | 默认值 | 在导言区覆盖 |
| --- | --- | --- |
| 正文字号及行距 | 11 / 14.2 pt | `\arcanabodysize{11}{14.2}` |
| 标题 | 23.5 / 26.5 pt | `\arcanatitlesize{23.5}{26.5}` |
| 作者 | 11 / 15.7 pt | `\arcanaauthorsize{11}{15.7}` |
| 机构 | 9.8 / 13.5 pt | `\arcanaaffiliationsize{9.8}{13.5}` |
| 关键词字号及行距 | 8.6 / 12 pt | `\arcanalinksize{8.6}{12}` |
| 普通名单姓名间距 | 6 mm | `\setlength{\ArcanaAuthorGap}{6mm}` |
| 论文牌高度 | 13 mm | `\setlength{\ArcanaPaperCardHeight}{13mm}` |
| 徽标高度 | 10 mm | `\setlength{\ArcanaBrandLogoHeight}{10mm}` |
| 墨色、深紫、银灰 | 三色 | `\arcanacolors{21162C}{5E0E8F}{AC9EBC}` |

[资源链接预览](preview/resource-buttons.png) 中，图标和加粗的深紫色文字共用一个点击区域，无底色或边框。链接字号比关键词大 8%，间距由 `\ArcanaLinkGap` 控制。Project 使用实心地球，GitHub 使用黑色标志，Hugging Face 保留彩色笑脸。灰阶模式自动使用单色标志。请保留 `logos/` 下的标志文件。

长名单的作者字号及行距为 9.3 / 13.4 pt，机构为 9 / 12.6 pt。显式设置的字号优先于自动调整。

## 正文结构

- `\section` 使用深紫编号和深紫粗体。节前留白大于节后留白。换页前会为标题和起始正文预留空间。
- `\subsection` 使用紫色编号和近黑粗体，`\subsubsection` 使用粗斜体，`\paragraph` 用于段首短标题。
- 图题放在图下，表题放在表上。公式、图、表均可用标准的 `\label`、`\ref` 和 `\eqref` 交叉引用。
- 默认在摘要后开始引言，PDF 书签包含各级标题和参考文献。长报告可以在 `\maketitle` 后启用 `\ArcanaContents`，生成单独的目录页。
- 页眉优先显示短标题。长度不足以同时容纳机构名和短标题时，自动保留短标题。建议用 `\runningtitle` 提供简短版本。

授权信息见 [LICENSE](LICENSE) 和 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
