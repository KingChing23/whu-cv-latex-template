% =============================================================================
% whu.cls — whu-cv-latex-template 中文简历模板的样式文件
%
% 基于 Kody 的 Chinese-resume-template-work 修改，MIT License
% https://github.com/kody1126/Chinese-resume-template-work
%
% 简历内容写在 whu.tex，这里只放样式。需使用 XeLaTeX 编译。
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{whu}[2026/12/27 v1.0 whu-cv-latex-template]

\RequirePackage{iftex}
\RequireXeTeX

% 字号等选项（10pt、11pt、12pt）原样交给 ctexart
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper,fontset=none]{ctexart}

% ── 西文字体 ──────────────────────────────────────────────
% 没有 Times New Roman 时，改用 TeX 发行版自带的 TeX Gyre Termes
\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{%
  \IfFontExistsTF{texgyretermes-regular.otf}{%
    \setmainfont{texgyretermes}[
      Extension      = .otf,
      UprightFont    = *-regular,
      BoldFont       = *-bold,
      ItalicFont     = *-italic,
      BoldItalicFont = *-bolditalic]}{}}

% ── 中文字体 ──────────────────────────────────────────────
% \whu@pickfont{结果}{候选字体}{兜底字体}：取第一个已安装的候选
\newcommand*{\whu@pickfont}[3]{%
  \let#1\@empty
  \@for\whu@font:=#2\do{%
    \ifx#1\@empty
      \expandafter\IfFontExistsTF\expandafter{\whu@font}{\let#1\whu@font}{}%
    \fi}%
  \ifx#1\@empty \def#1{#3}\fi}

% fonts/ 中同时放有这三个文件时，优先使用它们
\newif\ifwhu@localfonts
\IfFileExists{fonts/STSong.ttf}{%
  \IfFileExists{fonts/STHeiti.ttf}{%
    \IfFileExists{fonts/STKaiti.ttf}{\whu@localfontstrue}{}}{}}{}

\ifwhu@localfonts
  \setCJKmainfont[
    Path           = fonts/,
    BoldFont       = STHeiti.ttf,
    ItalicFont     = STKaiti.ttf,
    BoldItalicFont = STHeiti.ttf]{STSong.ttf}
  \setCJKsansfont[Path = fonts/]{STHeiti.ttf}
  \setCJKmonofont[Path = fonts/]{STHeiti.ttf}
\else
  \whu@pickfont{\whu@song}{STSong,SimSun,Noto Serif CJK SC}{FandolSong-Regular.otf}
  \whu@pickfont{\whu@hei}{STHeiti,SimHei,STXihei,Noto Sans CJK SC}{FandolHei-Regular.otf}
  \whu@pickfont{\whu@kai}{STKaiti,KaiTi}{FandolKai-Regular.otf}
  \whu@pickfont{\whu@sans}{Microsoft YaHei}{\whu@hei}
  \setCJKmainfont[
    BoldFont       = \whu@hei,
    ItalicFont     = \whu@kai,
    BoldItalicFont = \whu@hei]{\whu@song}
  \setCJKsansfont{\whu@sans}
  \setCJKmonofont{\whu@sans}
\fi

% ── 版面 ──────────────────────────────────────────────────
\RequirePackage[a4paper,margin=1.5cm]{geometry}
\pagestyle{empty}
\linespread{1.08}
\setlength{\emergencystretch}{1.5em}
\ctexset{autoindent=false}
\setlength{\parindent}{0pt}

% ── 颜色 ──────────────────────────────────────────────────
% sectioncolor 用于标题，linkcolor 用于链接；可在 whu.tex 中重新定义
\RequirePackage{xcolor}
\definecolor{sectioncolor}{RGB}{46,116,181}
\definecolor{linkcolor}{RGB}{0,112,192}

% ── 模块标题与列表 ────────────────────────────────────────
\RequirePackage{titlesec}
% 行距和字号写死为正文的值，这样标题放进 compact 环境时间距不变
\titleformat{\section}
  {\linespread{1.08}\Large\bfseries\color{sectioncolor}}{}{0em}{}
  [{\linespread{1.08}\normalsize\vspace{-0.84em}\rule{\textwidth}{1pt}\endgraf}]
\titlespacing{\section}{0pt}{7.1pt}{5.2pt}

\RequirePackage{enumitem}
\setlist[itemize]{leftmargin=1.1em, nosep, topsep=0.24em, itemsep=0.12em,
                  parsep=0em, label=\textbullet}

% ── 图片、表格与链接 ──────────────────────────────────────
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage[bookmarks=false]{hyperref}
\hypersetup{colorlinks=true, linkcolor=linkcolor, urlcolor=linkcolor}

% ── 页眉 ──────────────────────────────────────────────────
% \resumeheader{头像路径}{姓名}{信息表}
%   头像路径留空则不放头像；信息表每行三列，用 & 分隔、\\ 换行
\newcommand{\resumeheader}[3]{%
  \vspace*{\dimexpr-\topskip-1.5em\relax}\nointerlineskip % 页眉比上边距高 1.5em
  \if\relax\detokenize{#1}\relax
    \whu@identity{\linewidth}{#2}{#3}%
  \else
    \whu@identity{\dimexpr\linewidth-3.6cm\relax}{#2}{#3}%
    \begin{minipage}[t]{3.6cm}
      \vspace{0pt}\raggedleft
      \includegraphics[width=2.8cm,height=3.3cm,keepaspectratio]{#1}%
    \end{minipage}%
  \fi
  \par\vspace{0.3em}}

\newcommand{\whu@identity}[3]{%
  \begin{minipage}[t]{#1}
    \vspace{0pt}\centering
    {\Huge\bfseries #2\par}
    \vspace{0.75em}
    \whu@fit{\small}{#3}\whu@fit{\footnotesize}{#3}%
    \setlength{\extrarowheight}{0.35em}
    \begin{tabular*}{\linewidth}{@{}l@{\extracolsep{\fill}\hspace{0.6em}}l@{\hspace{0.6em}}l@{}}
      #3
    \end{tabular*}
  \end{minipage}}

% \whu@fit{更小的字号}{信息表}：信息表比可用宽度还宽时换用更小的字号
\newcommand{\whu@fit}[2]{%
  \sbox\@tempboxa{%
    \begin{tabular}{@{}l@{\hspace{0.6em}}l@{\hspace{0.6em}}l@{}}#2\end{tabular}}%
  \ifdim\wd\@tempboxa>\linewidth #1\fi}

% \info{标签}{内容}：页眉信息表中的一格
\newcommand{\info}[2]{\textbf{#1：}\,#2}

% \phone{号码}、\email{地址}：可点击；邮箱中的下划线直接写即可
\newcommand{\phone}[1]{\href{tel:#1}{#1}}
\newcommand{\email}[1]{%
  \begingroup
  \def\_{\string_}%
  \edef\whu@mail{#1}%
  \edef\whu@mail{\detokenize\expandafter{\whu@mail}}%
  \href{mailto:\whu@mail}{\whu@mail}%
  \endgroup}

% ── 正文 ──────────────────────────────────────────────────
% education 环境：学校 & 专业 · 学历 & 时间 \\
% \edunote{说明}：写在某所学校下一行的 GPA、排名、课程等
\newenvironment{education}
  {\par\begin{tabular*}{\linewidth}{%
     @{}>{\bfseries}l@{\extracolsep{\fill}}>{\bfseries}l>{\bfseries}r@{}}}
  {\end{tabular*}\par}
\newcommand{\edunote}[1]{%
  \multicolumn{3}{@{}l@{}}{% \makebox[0pt] 使说明行不影响上下两行的列宽
    \makebox[0pt][l]{\parbox[t]{\linewidth}{\small #1\strut}}}\\}

% \entry{标题}{时间}：一段实习或项目经历的标题行
\newcommand{\entry}[2]{%
  \par\if@nobreak\else\addvspace{0.6em}\fi
  \textbf{#1}\hfill\textbf{#2}\par\nobreak\smallskip}

% \subhead{项目背景}：小标题，颜色与大标题相同，自动加冒号
\newcommand{\subhead}[1]{\par\textcolor{sectioncolor}{\textbf{#1：}}}

% \skill{类别}{内容}：技能、证书、荣誉等，一条占一段
\newcommand{\skill}[2]{\par\textbf{#1：}#2\par}

% compact 环境：小一号字、单倍行距，用于把内容压进一页
\newenvironment{compact}
  {\par\small\linespread{1.0}\selectfont}
  {\par}

\endinput
