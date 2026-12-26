% ------------------------
% qmes-experiment-report.cls
% ------------------------
% Class Configuration

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{qmes-experiment-report}[2026/03/02 QMES Experiment Report Class]
\LoadClass[11pt,a4paper]{article}
% ------------------------
% Package Require

\RequirePackage{fancyhdr}
\RequirePackage{datetime}
\RequirePackage{titling}
\RequirePackage{etoolbox}
\RequirePackage{array}
\RequirePackage{lastpage}
\RequirePackage{geometry}  
\RequirePackage{shellesc}
\RequirePackage{fontspec}
\RequirePackage{booktabs}
\setmainfont{Liberation Sans}
\RequirePackage[table]{xcolor}
\RequirePackage{mdframed}
\RequirePackage{multirow}
\RequirePackage{multicol}
\RequirePackage{tikz}
\RequirePackage{tabularx}
\RequirePackage{listings}
\RequirePackage{indentfirst}
\RequirePackage{caption}
\RequirePackage[explicit]{titlesec}
\RequirePackage[colorlinks,linkcolor=black,citecolor=black,urlcolor=black]{hyperref}
% ------------------------
% Custom Env

\RequirePackage{ReportThesis/qmes-experiment-report}
% ------------------------
% Define

\newcommand{\@course}{}
\newcommand{\course}[1]{\renewcommand{\@course}{#1}}
\newcommand{\@wordcount}{}
\newcommand{\wordcount}[1]{\renewcommand{\@wordcount}{#1}}
\newcommand{\@coursetitle}{}
\newcommand{\coursetitle}[1]{\renewcommand{\@coursetitle}{#1}}
\newcommand{\@teamNo}{}
\newcommand{\teamNo}[1]{\renewcommand{\@teamNo}{#1}}
\newcommand{\@names}{}
\newcommand{\names}[1]{\renewcommand{\@names}{#1}}
% ------------------------
% Group Contributions

\newcommand{\@contriblist}{}
\newcommand{\addcontributor}[2]{%
    \appto{\@contriblist}{#1 & #2 \\}%
}
\newcommand{\clearcontributors}{%
    \renewcommand{\@contriblist}{}%
}
\newcommand{\printcontributors}{%
    \par\vspace{0.4em}%
    \noindent%
    \renewcommand{\arraystretch}{1.35}%
    \begin{tabularx}{\linewidth}{@{\extracolsep{\fill}}>{\raggedright\arraybackslash}p{3cm} X@{}}%
        \toprule
        \rowcolor{qmes_report_color}%
        \textcolor{white}{\bfseries Name} & \textcolor{white}{\bfseries Contribution} \\
        \midrule
        \@contriblist
        \bottomrule
    \end{tabularx}%
    \par\vspace{0.4em}%
}
\newcommand{\groupcontributions}{%
    \vspace{0.8em}%
    \noindent%
    {\color{qmes_report_color}\tikz\draw[qmes_report_color, fill=qmes_report_color] (0,0) rectangle (10pt,10pt); \hspace{3pt}\LARGE\bfseries Group Contributions}%
    \par\vspace{0.2em}%
    \printcontributors
}
% ------------------------
% Layout Design

\geometry{a4paper,left=20mm,right=20mm,top=20mm,bottom=20mm}

\captionsetup[table]{font=small}
\captionsetup[lstlisting]{font=small}
\captionsetup[figure]{font=small}

\setlength{\headheight}{15pt}
\setlength{\headsep}{0pt} %10pt
\setlength{\footskip}{35pt}
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[L]{\footnotesize QMUL Engineering School \@course \, | \@teamNo}
\fancyfoot[R]{\footnotesize \thepage{} of \pageref{LastPage}}
\renewcommand{\headrulewidth}{0pt}
\fancypagestyle{plain}{\pagestyle{fancy}}
% ------------------------
% Graphic Design

\RequirePackage{graphicx}
\RequirePackage{here}
\graphicspath{{Figures/}{./}}

% Fast figure command
% Usage: \fastfigure{FigureName}
% Equivalent to: \begin{figure}\centering\includegraphics[width=.6\textwidth]{FigureName}\end{figure}
\newcommand{\fastfigure}[1]{%
    \begin{figure}[htbp]
        \centering
        \includegraphics[width=.6\textwidth]{#1}
    \end{figure}
} 
% ------------------------
% Items

\RequirePackage{enumitem}
\setlist{noitemsep}
% ------------------------
% Listing

\definecolor{qmes_report_codeback}{RGB}{248, 248, 248}  
\definecolor{qmes_report_codecomment}{RGB}{1, 136, 0}
\definecolor{qmes_report_codekey}{RGB}{53, 53, 128}
\definecolor{qmes_report_codestring}{RGB}{122, 36, 47}
\definecolor{qmes_report_gray}{RGB}{0.5,0.5,0.5}

\lstdefinestyle{qmes_report_coding}{
    backgroundcolor=\color{qmes_report_codeback},   
    commentstyle=\color{qmes_report_codecomment},
    keywordstyle=\color{qmes_report_codekey},
    numberstyle=\tiny\color{qmes_report_gray},
    stringstyle=\color{qmes_report_codestring},
    breakatwhitespace=false,        
    basicstyle=\small\ttfamily,
    breaklines=true,                 
    captionpos=b,                    
    keepspaces=true,                 
    numbers=left,
    numbersep=8pt,
    showspaces=false,
    showstringspaces=false,
    showtabs=true,
    tabsize=2,
    aboveskip=12pt,
    belowskip=8pt,
    xleftmargin=10pt,				
    rulecolor=\color{qmes_report_gray},
    frame=single
}

\lstset{style=qmes_report_coding}
% ------------------------
% Custom Maketitle & Table of Contents

\renewcommand{\maketitle}{%
    \thispagestyle{empty}
    \noindent
    {\Huge\bfseries\color{qmes_report_color}\@coursetitle\par}
    \vskip 0.5em
    \noindent
    {\@teamNo\quad|\quad\@names\par}
    \vskip 2em
    \setcounter{page}{1}
}

\renewcommand{\tableofcontents}{%
    \setcounter{tocdepth}{2}%
    \section*{\contentsname}%
    \begin{multicols}{2}%
    \@starttoc{toc}%
    \end{multicols}%
}
% ------------------------
% Section Style

\titleformat{\section}
    {\color{qmes_report_color}\normalfont\Large\bfseries}
    {\thesection.}
    {0.5em}
    {#1}
    []

\titleformat{name=\section,numberless}
    {\color{qmes_report_color}\normalfont\Large\bfseries}
    {}
    {0em}
    {\tikz\draw[qmes_report_color, fill=qmes_report_color] (0,0) rectangle (7pt,7pt); \hspace{3pt} {#1}}
    []

\titleformat{\subsection}
    {\color{qmes_report_color}\normalfont\normalsize\bfseries}
    {\thesubsection.}
    {0.5em}
    {#1}
    []

\titleformat{name=\subsection,numberless}
    {\color{qmes_report_color}\normalfont\large\bfseries}
    {}
    {0em}
    {\tikz\draw[qmes_report_color, fill=qmes_report_color] (0,0) rectangle (6pt,6pt); \hspace{3pt} {#1}}
    []

\titleformat{\subsubsection}
    {\color{qmes_report_color}\normalfont\normalsize\bfseries}
    {\thesubsubsection.}
    {0.5em}
    {#1}
    []

\titleformat{name=\subsubsection,numberless}
    {\color{qmes_report_color}\normalfont\normalsize\bfseries}
    {}
    {0em}
    {\tikz\draw[qmes_report_color, fill=qmes_report_color] (0,0) rectangle (5pt,5pt); \hspace{3pt} {#1}}
    []
