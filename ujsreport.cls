% ujsreport.cls
% 江苏大学课程报告与结课论文模板
% 基于清华大学模板架构，融合江苏大学定制元素
%
% 版本：1.0.0
% 日期：2025-12-29
% 作者：Based on ThuThesis by Tsinghua TUNA

\NeedsTeXFormat{LaTeX2e}[2017/04/15]
\ProvidesClass{ujsreport}[2025/12/29 v1.0.0 Jiangsu University Report and Course Paper Template]

%% ============================================================================
%% 选项处理
%% ============================================================================

% 引入 kvoptions 宏包处理选项
\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=ujs, prefix=ujs@, setkeys=\kvsetkeys}

% 其他选项
\DeclareBoolOption[false]{twoside}        % 双面打印

% 处理未知选项
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{ctexbook}}

\ProcessKeyvalOptions*

%% ============================================================================
%% 加载基础文档类
%% ============================================================================

\ifujs@twoside
  \LoadClass[
    a4paper,
    twoside,
    openany,
    UTF8,
    fontset = none,
    zihao = -4,
    linespread = 1.5
  ]{ctexbook}[2017/04/01]
\else
  \LoadClass[
    a4paper,
    oneside,
    openany,
    UTF8,
    fontset = none,
    zihao = -4,
    linespread = 1.5
  ]{ctexbook}[2017/04/01]
\fi

%% ============================================================================
%% 检查编译引擎
%% ============================================================================

\RequirePackage{iftex}
\ifXeTeX\relax\else
  \ifLuaTeX\relax\else
    \ClassError{ujsreport}{%
      This template requires XeLaTeX or LuaLaTeX to compile.\MessageBreak
      Please use `xelatex' or `lualatex' instead of `pdflatex'%
    }{%
      See the template documentation for more information.%
    }
  \fi
\fi

%% ============================================================================
%% 引入核心宏包
%% ============================================================================

% 基础工具宏包
\RequirePackage{etoolbox}
\RequirePackage{xparse}
\RequirePackage{filehook}

% 页面设置
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{titletoc}
\RequirePackage{enumitem}

% 数学支持
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amsthm}

% 字体设置
\RequirePackage{fontspec}
\ifXeTeX
  \RequirePackage{xeCJK}
\else
  \RequirePackage{luatexja}
\fi

% 图表支持
\RequirePackage{graphicx}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{booktabs}
\RequirePackage{diagbox}
\RequirePackage{multirow}
\RequirePackage{longtable}
\RequirePackage{float}

% 参考文献
\RequirePackage[square,numbers,comma,sort&compress]{natbib}

% 超链接
\RequirePackage[colorlinks=true]{hyperref}
\RequirePackage{url}

% 其他工具
\RequirePackage{setspace}
\RequirePackage{color}
\RequirePackage{threeparttable}
\RequirePackage{ulem}
\RequirePackage{tikz}

% 算法
\RequirePackage[ruled,linesnumbered,algochapter]{algorithm2e}
\SetAlgorithmName{算法}{算法}{算法列表}
\SetKwInput{KwIn}{输入}
\SetKwInput{KwOut}{输出}
\renewcommand{\algorithmcfname}{算法}

% 代码
\RequirePackage{listings}
\lstset{
  basicstyle=\small\ttfamily,
  keywordstyle=\color{blue},
  commentstyle=\color{gray},
  stringstyle=\color{red},
  numbers=left,
  numberstyle=\tiny,
  numbersep=5pt,
  frame=single,
  breaklines=true,
  captionpos=b,
  tabsize=2
}

%% ============================================================================
%% 字体配置
%% ============================================================================

% 数学字体配置
% 使用 Times New Roman 作为西文主字体
\setmainfont{Times New Roman}

% unicode-math 数学字体
\RequirePackage{unicode-math}
\setmathfont{Latin Modern Math}

% 中文字体设置
\ifXeTeX
  \setCJKmainfont{SimSun}[
    AutoFakeBold = 2.5,
    ItalicFont = KaiTi
  ]
  \setCJKsansfont{SimHei}[AutoFakeBold = 2.5]
  \setCJKmonofont{FangSong}
  \newCJKfontfamily\zhongsong{STZhongsong}[AutoFakeBold = 2.5]
  \newCJKfontfamily\heiti{SimHei}[AutoFakeBold = 2.5]
  \newCJKfontfamily\kaishu{KaiTi}[AutoFakeBold = 2.5]
  \newCJKfontfamily\fangsong{FangSong}[AutoFakeBold = 2.5]
\else
  % LuaTeX 字体设置
  \setCJKmainfont{SimSun}[AutoFakeBold = 2.5]
  \setCJKsansfont{SimHei}[AutoFakeBold = 2.5]
  \setCJKmonofont{FangSong}
\fi

%% ============================================================================
%% 页面设置
%% ============================================================================

\geometry{
  paper = a4paper,
  % 向上为双行页眉预留 19pt，保持横线和正文起点不变
  top = \dimexpr25mm-19pt\relax,
  bottom = 20mm,
  left = 25mm,
  right = 20mm,
  bindingoffset = 5mm,
  headheight = 32pt,
  foot = 6.4mm,
  includeheadfoot
}

%% ============================================================================
%% 标题格式设置
%% ============================================================================

\ctexset{
  contentsname = 目~~录,
  % 一级标题：三号粗黑体，居中
  % 一级标题：小三号粗黑体，居中
  chapter/format = \zihao{-3}\bfseries\heiti\centering,
  chapter/aftername = ~~,
  chapter/beforeskip = 3.2ex,
  chapter/afterskip = 3.9ex,
  chapter/fixskip = true,
  chapter/pagestyle = mainmatter,
  % 二级标题：四号粗黑体
  section/format = \zihao{4}\bfseries\heiti,
  section/aftername = ~~,
  section/beforeskip = 3ex,
  section/afterskip = 3ex,
  section/fixskip = true,
  % 三级标题：小四号粗黑体
  subsection/format = \zihao{-4}\bfseries\heiti,
  subsection/aftername = ~~,
  subsection/beforeskip = 2ex,
  subsection/afterskip = 2ex,
  subsection/fixskip = true
}

%% ============================================================================
%% 页眉页脚设置
%% ============================================================================

% 仅保留章名，兼容 \chapter[短标题]{长标题}
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}

% 普通标题保持原字号，过长时等比缩小，避免占用相邻栏位
\newcommand{\ujs@fitheader}[2]{%
  \sbox\@tempboxa{#2}%
  \ifdim\wd\@tempboxa>#1\relax
    \resizebox{#1}{!}{\usebox\@tempboxa}%
  \else
    \usebox\@tempboxa
  \fi
}

% 首页两行共用相同的三栏宽度，题目始终相对版心居中
\newcommand{\ujs@headerrow}[3]{%
  \hbox to \headwidth{%
    \makebox[.18\headwidth][l]{\ujs@fitheader{.18\headwidth}{#1}}%
    \hfil\ujs@fitheader{.60\headwidth}{#2}\hfil
    \makebox[.18\headwidth][r]{\ujs@fitheader{.18\headwidth}{#3}}%
  }%
}

\newcommand{\ujs@bodyheader}{%
  \ifnum\value{page}=1\relax
    \vbox{%
      \ujs@headerrow{\ujs@value@author}{\ujs@value@title}{\ujs@value@studentid}%
      \zihao{-5}\baselineskip=14pt
      \ujs@headerrow{\ujs@value@date}{\ujs@value@ecourse}{\ujs@value@year}%
    }%
  \else
    % 按正文页码判断，单面排版也能交替显示
    \hbox to \headwidth{%
      \ifodd\value{page}%
        \ujs@fitheader{.9\headwidth}{\ifdefempty{\ujs@value@oddheader}{\leftmark}{\ujs@value@oddheader}}%
        \hfil\thepage
      \else
        \thepage\hfil\ujs@fitheader{.9\headwidth}{\ujs@value@headertext}%
      \fi
    }%
  \fi
}

% 前置部分单独设置，参考文献等后置部分沿用正文页眉
\renewcommand{\headrulewidth}{0.5pt}
\fancypagestyle{frontmatter}{%
  \fancyhf{}
  \fancyhead[C]{\normalfont\zihao{5}\ujs@fitheader{\headwidth}{\ujs@value@headertext}}
  \fancyfoot[C]{\zihao{5}\thepage}
}
\fancypagestyle{mainmatter}{%
  \fancyhf{}
  \fancyhead[C]{\normalfont\zihao{5}\ujs@bodyheader}
}
\pagestyle{mainmatter}

% 摘要和目录使用大写罗马数字
\renewcommand{\frontmatter}{%
  \clearpage
  \@mainmatterfalse
  \pagenumbering{Roman}
  \ctexset{chapter/pagestyle=frontmatter}
  \pagestyle{frontmatter}
}

% 正文开始时切换页面样式
\renewcommand{\mainmatter}{%
  \clearpage
  \@mainmattertrue
  \pagenumbering{arabic}
  \ctexset{chapter/pagestyle=mainmatter}
  \pagestyle{mainmatter}
}

%% ============================================================================
%% 图表格式设置
%% ============================================================================

% 放宽图文混排比例，允许图表灵活浮动
\renewcommand{\topfraction}{0.9}
\renewcommand{\bottomfraction}{0.4}
\renewcommand{\textfraction}{0.1}
\floatplacement{figure}{htbp}
\floatplacement{table}{htbp}

\DeclareCaptionFont{wukai}{\zihao{5}\kaishu}
\captionsetup{
  labelsep = space,
  font = wukai
}

% 双语图表标题支持
\RequirePackage[list=off]{bicaption}
\captionsetup[figure][bi-second]{name=Fig.}
\captionsetup[table][bi-second]{name=Tab.}

%% ============================================================================
%% 目录格式设置
%% ============================================================================

% 目录标题：二号黑体居中
\renewcommand{\contentsname}{\zihao{2}\heiti 目~~录}

% 目录内容格式
% 一级目录：四号宋体
\titlecontents{chapter}[0em]{\zihao{4}}{\thecontentslabel~~}{}{\titlerule*[0.25em]{.}\contentspage}
% 二级目录：小四宋体
\titlecontents{section}[2em]{\zihao{-4}}{\thecontentslabel~~}{}{\titlerule*[0.25em]{.}\contentspage}
% 三级目录：小四宋体
\titlecontents{subsection}[4em]{\zihao{-4}}{\thecontentslabel~~}{}{\titlerule*[0.25em]{.}\contentspage}

%% ============================================================================
%% 用户配置接口
%% ============================================================================

% 定义标签
\def\ujs@label@studentid{学号}
\def\ujs@label@class{班级}
\def\ujs@label@author{姓名}
\def\ujs@label@reporttype{报告类型}
\def\ujs@label@cabstract{摘~~要}
\def\ujs@label@eabstract{ABSTRACT}
\def\ujs@label@ckeywords{关键词}
\def\ujs@label@ekeywords{Keywords}

% 定义值存储
\def\ujs@value@title{}
\def\ujs@value@headertext{江苏大学课程报告}
\def\ujs@value@oddheader{}
\def\ujs@value@ecourse{}
\def\ujs@dateyear{\number\year}
\def\ujs@value@year{\ujs@dateyear}
\def\ujs@value@studentid{}
\def\ujs@value@class{}
\def\ujs@value@author{}
\def\ujs@value@reporttype{}
\def\ujs@value@date{\today}
\def\ujs@value@ckeywords{}
\def\ujs@value@ekeywords{}

% 定义用户命令
\newcommand{\ctitle}[1]{\def\ujs@value@title{#1}}
\newcommand{\headertext}[1]{\def\ujs@value@headertext{#1}}
\newcommand{\oddheadertext}[1]{\def\ujs@value@oddheader{#1}}
\newcommand{\ecourse}[1]{\def\ujs@value@ecourse{#1}}
\newcommand{\reportyear}[1]{\def\ujs@value@year{#1}}
\newcommand{\studentid}[1]{\def\ujs@value@studentid{#1}}
\newcommand{\class}[1]{\def\ujs@value@class{#1}}
\renewcommand{\author}[1]{\def\ujs@value@author{#1}}
\newcommand{\reporttype}[1]{\def\ujs@value@reporttype{#1}}
% 从日期中提取四位年份，显式指定的 \reportyear 优先
\ExplSyntaxOn
\RenewDocumentCommand \date { m }
  {
    \def\ujs@value@date{#1}
    \regex_extract_once:nnNTF { [0-9]{4} } {#1} \l_tmpa_seq
      { \cs_set:Npx \ujs@dateyear { \seq_item:Nn \l_tmpa_seq {1} } }
      { \def\ujs@dateyear{\tl_if_eq:nnT {#1} {\today} {\number\year}} }
  }
\ExplSyntaxOff
\newcommand{\ckeywords}[1]{\def\ujs@value@ckeywords{#1}}
\newcommand{\ekeywords}[1]{\def\ujs@value@ekeywords{#1}}

% 统一配置接口（类似清华模板的 \thusetup）
\newcommand{\ujssetup}[1]{\kvsetkeys{ujs}{#1}}

%% ============================================================================
%% 封面设置
%% ============================================================================

% 固定宽度标签（4个字符宽度）
\newcommand{\infolabel}[1]{\makebox[4em][s]{#1}}

\renewcommand{\maketitle}{%
  \begin{titlepage}
    \hypersetup{pageanchor=false}% 避免与正文第一页共用 page.1
    \pagestyle{empty}
    \begin{center}
      % 标题
      \vspace*{1cm}
      {\fontsize{26pt}{39pt}\selectfont\heiti 江\ 苏\ 大\ 学\ 课\ 程\ 报\ 告}

      \vspace{2cm}

      % 校徽
      \includegraphics[width=5cm]{figures/logo/ujslogo.pdf}

      \vspace{2cm}

      % 题目
      {\fontsize{16pt}{24pt}\selectfont\heiti\ujs@value@title}

      \vspace{1.5cm}
    \end{center}

    % 信息区域
    \begin{flushleft}
      \hspace{3cm}
      \begin{minipage}{12cm}
        {\fontsize{16pt}{24pt}\selectfont\heiti
          \infolabel{\ujs@label@studentid}：\underline{\makebox[7.5cm]{\ujs@value@studentid}}\\[0.8cm]
          \infolabel{\ujs@label@class}：\underline{\makebox[7.5cm]{\ujs@value@class}}\\[0.8cm]
          \infolabel{\ujs@label@author}：\underline{\makebox[7.5cm]{\ujs@value@author}}\\[0.8cm]
          \infolabel{\ujs@label@reporttype}：\underline{\makebox[7.5cm]{\ujs@value@reporttype}}
        }
      \end{minipage}
    \end{flushleft}

    \vfill

    % 底部日期
    \begin{center}
      {\fontsize{16pt}{24pt}\selectfont\heiti\ujs@value@date}
    \end{center}

    \vspace{1cm}
  \end{titlepage}
  \clearpage
}

%% ============================================================================
%% 摘要环境
%% ============================================================================

% 中文摘要环境
\newenvironment{ujscabstract}{%
  \chapter*{\ujs@label@cabstract}
  \addcontentsline{toc}{chapter}{\ujs@label@cabstract}
}{%
  \par\vspace{2ex}\noindent
  {\heiti\ujs@label@ckeywords：}\ujs@value@ckeywords
  \clearpage
}

% 英文摘要环境
\newenvironment{ujseabstract}{%
  \chapter*{\ujs@label@eabstract}
  \addcontentsline{toc}{chapter}{\ujs@label@eabstract}
}{%
  \par\vspace{2ex}\noindent
  {\bfseries\ujs@label@ekeywords: }\ujs@value@ekeywords
  \clearpage
}

% 为了兼容性，保留旧名称（如果没有冲突）
\AtBeginDocument{%
  \@ifundefined{cabstract}{%
    \newenvironment{cabstract}{\ujscabstract}{\endujscabstract}
  }{}%
  \@ifundefined{eabstract}{%
    \newenvironment{eabstract}{\ujseabstract}{\endujseabstract}
  }{}%
}

%% ============================================================================
%% 其他环境
%% ============================================================================

% 附录设置
\renewcommand{\appendix}{%
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \gdef\@chapapp{\appendixname}%
  \gdef\thechapter{\@Alph\c@chapter}%
  \ctexset{chapter/number=\Alph{chapter}}
}

%% ============================================================================
%% 超链接配置
%% ============================================================================

\AtBeginDocument{%
  \hypersetup{
    linkcolor = black,
    citecolor = black,
    urlcolor = blue,
    bookmarksnumbered = true,
    bookmarksopen = true,
    pdftitle = {\ujs@value@title},
    pdfauthor = {\ujs@value@author}
  }
}

%% ============================================================================
%% 参考文献设置
%% ============================================================================

\bibliographystyle{gbt7714-numerical}

% 参考文献标题：左顶格
\renewcommand\bibname{参考文献}
\renewcommand{\bibsection}{%
  \clearpage
  \markboth{\bibname}{}
  \phantomsection
  \addcontentsline{toc}{chapter}{\bibname}
  \begin{center}
    \zihao{-3}\bfseries\heiti\bibname
  \end{center}
  \vspace{1em}
}

%% ============================================================================
%% 辅助命令
%% ============================================================================

% 圆圈数字命令（来自江苏大学模板）
\newcommand*{\circled}[1]{\lower.7ex\hbox{\tikz\draw (0pt, 0pt)%
  circle (.5em) node {\makebox[1em][c]{\small #1}};}}

% 空白页命令
\newcommand{\myemptypage}{%
  \clearpage
  \thispagestyle{empty}
  \mbox{}
  \clearpage
}

%% ============================================================================
%% 结束定义
%% ============================================================================

\endinput
