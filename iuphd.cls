% Indiana University Bloomington PhD dissertation class.
% This is LaTeX's standard report class plus the Graduate School's layout rules.
% You should not need to edit it. Your settings are in dissertation.tex.

\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{iuphd}[2026/12/27 Indiana University dissertations]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions
\LoadClass[letterpaper,11pt]{report}

%%%%%%%%%% Packages %%%%%%%%%%
\RequirePackage{setspace}
\RequirePackage{textcase}
\RequirePackage{amsmath}
\RequirePackage{unicode-math}      % also loads fontspec
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{rotating}          % sidewaystable and sidewaysfigure
\RequirePackage[section]{placeins} % keeps figures and tables in their own section
\RequirePackage{xurl}              % line breaks in long URLs
\RequirePackage[font={normalsize,doublespacing},margin=1pt]{caption}

%%%%%%%%%% Fonts %%%%%%%%%%
% Times New Roman, or its free look-alike TeX Gyre Termes where it is not installed.
\defaultfontfeatures[texgyretermes]{Extension=.otf, UprightFont=*-regular,
  BoldFont=*-bold, ItalicFont=*-italic, BoldItalicFont=*-bolditalic}
\IfFontExistsTF{Times New Roman}
  {\newcommand\iu@font{Times New Roman}}
  {\newcommand\iu@font{texgyretermes}}
\setmainfont{\iu@font}
\setmonofont{\iu@font}[Ligatures=NoCommon]
\setmathfont{texgyretermes-math.otf}

%%%%%%%%%% Page layout %%%%%%%%%%
% One-inch margins, double spacing, page number centered at the bottom.
\setlength\textwidth{\dimexpr\paperwidth-2in\relax}
\setlength\textheight{\dimexpr\paperheight-2in\relax}
\setlength\oddsidemargin{0in}
\setlength\evensidemargin{0in}
\setlength\topmargin{0in}
\setlength\headheight{0in}
\setlength\headsep{0in}
\setlength\footskip{0.5in}
\setlength\maxdepth{0pt}
\doublespacing
% Keep overhanging letters inside the margins.
\setlength\leftskip{1pt}
\setlength\@rightskip{1.5pt}
\setlength\rightskip{\@rightskip}
\setlength\emergencystretch{2em}
% No single lines at the top or bottom of a page.
\clubpenalty=10000 \@clubpenalty=10000 \widowpenalty=10000 \displaywidowpenalty=10000
% Footnotes must be at least 10 pt; the default for 11 pt text is 9 pt.
\ifnum\@ptsize=1 \let\footnotesize\small \fi
% Long quotations are single-spaced.
\AddToHook{env/quote/begin}{\par\setstretch{1}}
\AddToHook{env/quotation/begin}{\par\setstretch{1}}
\AddToHook{env/verse/begin}{\par\setstretch{1}}
% Let text share a page with a large figure; figure-only pages start at the top.
\renewcommand\topfraction{.9}
\renewcommand\bottomfraction{.8}
\renewcommand\textfraction{.08}
\renewcommand\floatpagefraction{.85}
\setlength\@fptop{0pt}

%%%%%%%%%% Headings %%%%%%%%%%
\def\@chapter[#1]#2{%
  \refstepcounter{chapter}%
  \addcontentsline{toc}{chapter}{\protect\numberline{\@chapapp\hspace{2mm}\thechapter}#1}%
  \@makechapterhead{#2}\@afterheading}
\def\@makechapterhead#1{%
  {\centering\bfseries\interlinepenalty\@M
   \@chapapp\space\thechapter\par\nobreak\vskip 20pt
   #1\par\nobreak\vskip 40pt}}
\def\@makeschapterhead#1{%
  {\centering\interlinepenalty\@M #1\par\nobreak\vskip 40pt}}
\renewcommand\section{\@startsection{section}{1}{0pt}%
  {-3.5ex \@plus -1ex \@minus -.2ex}{2.3ex \@plus .2ex}{\normalfont\bfseries}}
\renewcommand\subsection{\@startsection{subsection}{2}{0pt}%
  {-3.25ex \@plus -1ex \@minus -.2ex}{1.5ex \@plus .2ex}{\normalfont\bfseries}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{0pt}%
  {-3.25ex \@plus -1ex \@minus -.2ex}{1.5ex \@plus .2ex}{\normalfont\bfseries}}

%%%%%%%%%% Table of contents and lists %%%%%%%%%%
\renewcommand\contentsname{TABLE OF CONTENTS}
\renewcommand\listfigurename{LIST OF FIGURES}
\renewcommand\listtablename{LIST OF TABLES}
\renewcommand\@pnumwidth{3.55em}
\renewcommand\@tocrmarg{3.55em}
\newcommand\iu@list[2]{\chapter*{#1}\addcontentsline{toc}{chapter}{#1}\@starttoc{#2}}
\renewcommand\listoffigures{\iu@list{\listfigurename}{lof}}
\renewcommand\listoftables{\iu@list{\listtablename}{lot}}
\renewcommand*\l@chapter[2]{%
  \addpenalty{-\@highpenalty}%
  \vskip 0.24em \@plus 1pt
  \begingroup
    \setlength\@tempdima{6.2em}% width of "Chapter 1"
    \parindent 0pt \rightskip\@pnumwidth \parfillskip -\@pnumwidth
    \leavevmode \advance\leftskip\@tempdima \hskip -\leftskip
    #1%
    \if\relax\detokenize{#2}\relax % no page number, as for the CV
      \parfillskip\@flushglue
    \else
      \nobreak\leaders\hbox{$\m@th\mkern\@dotsep mu.\mkern\@dotsep mu$}%
      \hfill\nobreak\hb@xt@\@pnumwidth{\hfil #2}%
    \fi
    \par \penalty\@highpenalty
  \endgroup}

%%%%%%%%%% Your details %%%%%%%%%%
\newcommand*\iu@department{}
\newcommand*\iu@copyrightyear{}
\newcommand*\iu@defensedate{}
\newcommand*\iu@committee{}
\newcommand*\department[1]{\renewcommand*\iu@department{#1}}
\newcommand*\copyrightyear[1]{\renewcommand*\iu@copyrightyear{#1}}
\newcommand*\defensedate[1]{\renewcommand*\iu@defensedate{#1}}
\newcommand*\committeemember[1]{\g@addto@macro\iu@committee{%
  \raisebox{2.7bp}{\rule{260bp}{0.4pt}}\par #1\par\vskip\baselineskip}}

%%%%%%%%%% Front and back matter %%%%%%%%%%
% Positions follow the Graduate School's sample title page (phdtitlepage.docx). The title
% is in a box of fixed height, so its length does not move the lines below it.
\renewcommand\maketitle{%
  \begin{titlepage}
  \null\nointerlineskip
  \centering
  \parskip 0pt
  \setstretch{1}%
  \fontsize{12bp}{13.8bp}\selectfont
  {\fontsize{14bp}{16.1bp}\selectfont
   \vskip\dimexpr 105bp-\topskip-\ht\strutbox\relax
   \vbox to \dimexpr 183.34bp+\ht\strutbox\relax{%
     \advance\leftskip 54.7bp \advance\rightskip 54.7bp
     \strut\MakeTextUppercase{\@title}\par\vfil}}
  \nointerlineskip
  \begin{tabular}[t]{c}\@author\end{tabular}\par
  \vskip 138.1bp
  Submitted to the faculty of the Graduate School in partial \\
  fulfillment of the requirements \\
  for the degree \\
  Doctor of Philosophy \\
  in the \iu@department, \\
  Indiana University \\
  \@date\par
  \end{titlepage}}

% Positions follow the sample acceptance page (phdacceptancepage.docx).
\newcommand\acceptancepage{%
  \newpage
  \null\nointerlineskip
  \begingroup
  \parskip 0pt \parindent 0pt \leftskip 0pt \rightskip 0pt
  \setstretch{1}%
  \fontsize{12bp}{13.8bp}\selectfont
  \vskip\dimexpr 15.75bp-\topskip-\ht\strutbox\relax
  {\centering
   \strut Accepted by the Graduate Faculty, Indiana University, in partial fulfillment of the \\
   requirements for the degree of Doctor of Philosophy.\par}
  \fontsize{12bp}{22.9bp}\selectfont
  \vskip 37.8bp
  Doctoral Committee\par
  {\raggedleft\iu@committee}
  Date of defense -- \iu@defensedate\par
  \endgroup
  \newpage}

% Pages before Chapter 1 are numbered from ii; Chapter 1 starts at page 1.
\newenvironment{frontmatter}
  {\pagenumbering{roman}\setcounter{page}{2}}
  {\clearpage\pagenumbering{arabic}}

\newenvironment{centeredpage}
  {\newpage\null\vfill\begin{center}}
  {\end{center}\vfill\null\newpage}
\newcommand\copyrightpage{%
  \begin{centeredpage}
  Copyright \copyright\ \iu@copyrightyear \\ \@author
  \end{centeredpage}}
\newenvironment{dedication}{\begin{centeredpage}}{\end{centeredpage}}
\newenvironment{acknowledgments}{\chapter*{ACKNOWLEDGMENTS}}{\newpage}
\newenvironment{preface}{\chapter*{PREFACE}}{\newpage}
\renewenvironment{abstract}
  {\newpage
   \begin{center}
   \@author\par\vspace{20pt}
   \MakeTextUppercase{\@title}\par\vspace{20pt}
   \end{center}\par}
  {\newpage}

% The CV has no page numbers, also not in the table of contents.
\newenvironment{curriculumvitae}
  {\clearpage
   \pagenumbering{gobble}\pagestyle{empty}%
   \chapter*{CURRICULUM VITAE}\thispagestyle{empty}%
   \addcontentsline{toc}{chapter}{CURRICULUM VITAE}%
   \setlength\parindent{0pt}\setlength\parskip{0.25\baselineskip}}
  {\clearpage}
