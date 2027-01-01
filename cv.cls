\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}[My custom CV]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt, a4paper]{article}


\RequirePackage{hyperref}
\RequirePackage{float}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{tabularx}
\RequirePackage{array}
\RequirePackage{fontawesome}
\RequirePackage{ragged2e}

\RequirePackage{tikz}
\usetikzlibrary{math}
\usetikzlibrary{calc}

\setlength{\parindent}{0pt}

\RequirePackage{hyperref}
\hypersetup{
  hidelinks
}
\pagestyle{empty}

% =====================================
% =             colors                =
% =====================================

\definecolor{headerbg}{HTML}{531253}
\definecolor{columnbg}{HTML}{C6D8FF}
\definecolor{text1}{HTML}{0077B6}
\definecolor{underline}{HTML}{388659}
\definecolor{fadedtext}{HTML}{857C8D}


% =====================================
% =            Variables              =
% =====================================

\def\cv@rcrightmargin{9}
\def\cv@lcrightmargin{2}
\def\cv@lctextyshift{-8.5}
\def\cv@rcwidth{10.5}

\newcommand{\name}[1]{\def\cv@name{\uppercase{#1}}}
\newcommand{\address}[1]{\def\cv@address{#1}}
\newcommand{\phone}[1]{\def\cv@phone{#1}}
\newcommand{\email}[1]{\def\cv@email{#1}}
\newcommand{\position}[1]{\def\cv@position{#1}}
\newcommand{\photo}[1]{\def\cv@photo{#1}}


\newcommand{\definetikzvar}{
  \tikzmath{
    \r = 3.5;
    \lcwidth = 2 * \r;
    \lcheight = 22;
    \lcyshift = -6;
    \photoborderradius = 3;
    \photoborderwidth = 0.4;
    \photozoom = 3;
    \photoradius = \r+\photozoom;
    \headerheight = 6;
    \rightmargin = 35; % why is it not in cm
    \lctopmargin = -0.75; % lc=left column
    \borderradius = 1;
    \photobgheight = 10;
  }
}

% =====================================
% =         Text Things               =
% =====================================

\newcommand{\textbox}[4]{
% #1 horizontal coordinate
% #2 vertical coordinate (according to Tikz so negative)
% #3 width
% #4 content
\begin{tikzpicture}[remember picture,overlay]
        \node[
            anchor=north west,
            inner sep=0pt
        ] at ($(current page.north west)+(#1,#2)$)
        {%
        	\begin{minipage}[t]{#3}
            	#4
            \end{minipage}
        };
    \end{tikzpicture}%
}

\newcommand{\makeheader}{
 \textbox{\cv@rcrightmargin cm}{-1.5cm}{\cv@rcwidth cm}{
	{\Huge \bfseries \textcolor{white}{\cv@name}} \\
	$ $\\
	{\Large \textcolor{white}{\textbf{\cv@position}}} \\
	$ $\\
	\textcolor{white}{
	\renewcommand{\arraystretch}{1.5}
  \begin{tabular}{p{5pt} p{8cm}}
    \faMapMarker & \cv@address \\
    \faPhone & \cv@phone \\
    \faEnvelope & \cv@email
  \end{tabular}
	}
}
}

% Titles 
\newcommand{\cvtitle}[2]{
% #1  text
% #2 color
  \vspace{0.3cm}
  {\large\textbf{\uppercase{#1}}}\par 
  \vspace{-7pt}
  {\color{#2}\rule{\linewidth}{2pt}}\par 
  \vspace{0.1cm}
}

% Experiences 
\newcommand{\rightcolumn}[1]{
 \textbox{\cv@rcrightmargin cm}{-6.5cm}{\cv@rcwidth cm}{
 	% ligne sur le côté ??? 
  #1
  }
}

\newenvironment{cvexperience}{
 	\cvtitle{Experience}{text1}
  }{}

\newcommand{\leftcolumn}[1]{
  \textbox{\cv@lcrightmargin cm}{\cv@lctextyshift}{5.5cm}{
        #1
  }
}

\newenvironment{cvlanguage}{
  \cvtitle{Languages}{text1}
    \begin{tabular}{l c l}
  }{
    \end{tabular}
  }


\newenvironment{cvtaglist}[1]{%
  \cvtitle{#1}{text1}
  \par
  \RaggedRight
  \setlength{\spaceskip}{3pt plus 0pt minus 0pt}%
}{%
  \par
}

\newenvironment{cvskills}{
    \begin{cvtaglist}{Skills}
  }{
    \end{cvtaglist}
  }

\newenvironment{cvhobbys}{
    \begin{cvtaglist}{Hobbys}
}{
    \end{cvtaglist}
}

\newenvironment{cvrefs}{
  \cvtitle{References}{text1}
}{}


\newcommand{\cvtag}[1]{% % TODO : centered text + space btw lines
  \tikz[baseline]\node[
    anchor=base,
    draw=text1,
    rounded corners=2pt,
    inner xsep=0.15cm,
    inner ysep=2pt,
    text height=5pt,
    text depth=1pt
  ]{#1};%
  \hspace{2pt}%
}


\newenvironment{cveducation}{
  \cvtitle{Education}{text1}
}{}

\newenvironment{aboutme}{
  \cvtitle{About Me}{text1}
  \begin{small}
  }{\end{small}}

\newenvironment{cvprojects}{
  % Projets + Thesis
  \cvtitle{Projects}{text1}
}{}

\newcommand{\languageitem}[2]{
  #1 & : & #2 \\
}

\newcommand{\projectitem}[5]{
	% #1 Name
	% #2 What ?
	% #3 Date
	% #4 Where
	% #5 Description
	\noindent
  {\textbf{#1 $\vert$ #2}} \par
  \vspace{0.1cm}
  \begin{small} 
    \color{fadedtext}
      \begin{tabular}{p{1pt} p{5cm} p{1pt} p{4.5cm}}
        \faCalendar & #3 &
        \faMapMarker & #4 \\
      \end{tabular} \par 
      \vspace{0.1cm}
      #5 \par
  \end{small}
  \vspace{-5pt}
  \noindent
  \tikz[baseline=0pt]{\draw[dashed, line width=1pt, color=text1] (0,0)--(\linewidth,0); }\par
  \vspace{.2cm}
  }

\newcommand{\educationitem}[4]{
  % #1 
  % #2 
  % #3 
  % #4 
  \raggedright
  \begin{small}
    \setlength{\parindent}{0pt}
  {\textbf{ #1 $\vert$ #2 }} \par 
  \vspace{0.1cm}
  \begin{tabular}{p{5pt} l}
    \faCalendar & #3 \\
    \faMapMarker & #4 \\
  \end{tabular} \par
  \end{small}
  \noindent
  \tikz[baseline=0pt]{\draw[dashed, line width=1pt, color=text1] (0,0)--(\linewidth,0); }\par
  \vspace{.2cm}
}


% Experiences
\newcommand{\experienceitem}[5]{ % TODO : wrap inside something for multi-cols
	% #1 Position
	% #2 Employer
	% #3 Date
	% #4 Where
	% #5 Description
	\noindent
  {\textbf{#1 $\vert$ #2}} \par
  \vspace{0.1cm}
  \begin{small} 
    \color{fadedtext}
      \begin{tabular}{p{1pt} p{5cm} p{1pt} p{4.5cm}}
        \faCalendar & #3 &
        \faMapMarker & #4 \\
      \end{tabular} \par 
      \vspace{0.1cm}
      #5 \par
  \end{small}
  \vspace{-5pt}
  \noindent
  \tikz[baseline=0pt]{\draw[dashed, line width=1pt, color=text1] (0,0)--(\linewidth,0); }\par
  \vspace{.2cm}
}

% =====================================
% =            Drawing                =
% =====================================

\newcommand{\makecv}{
  \definetikzvar
  \drawbg 
  \makeheader
}

\newcommand{\rectroundangles}[4]{
  % #1 coordinate
  % #2 width
  % #3 height
  % #4 angle radius
  \filldraw[columnbg] (#1)++(0, -#4) arc[start angle = 180, delta angle=-90, radius=#4]--++(#2 - 2 * #4,0)
    arc[start angle=90, delta angle=-90, radius=#4 ] 
    --++(0, -#3 + 2 * #4 )
    arc[start angle=0, delta angle=-90, radius = #4]
    --++(-#2 + 2 * #4, 0)
    arc[start angle=270, delta angle=-90, radius=#4]
    --++(0, #3- 2*#4)
    --cycle;
}


\newcommand{\drawbg}{
  \begin{tikzpicture}[remember picture,overlay]
    % coordinates
    \coordinate (A) at ($(current page.north west)+(\rightmargin, \lctopmargin)$); 
    \coordinate (B) at ($(A)+(\r, -\r)$);
    \coordinate(C) at ($(A) + (0,\lcyshift)$);
      
    \fill[headerbg]  ($(current page.north west)+(0,0)$) --  ($(current page.north east)+(0,0)$) -- ($(current page.north east)+(0,-\headerheight)$) -- ($(current page.north west)+(0,-\headerheight)$) --cycle ;  
      
    % Column Background
    \rectroundangles{C}{\lcwidth}{\lcheight}{\borderradius}

    %\node at (A) {$A$};
    \fill[white] (B) circle (\photoborderradius + \photoborderwidth);
    
    \clip (B) circle (\photoborderradius);
      \node at (B) {
        \includegraphics[width=\photoradius cm, height= \photoradius cm]{\cv@photo}
    };
  \end{tikzpicture}
}
