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

% TODO : Make margins be the same on both sides and for all minipages (automated)

% =====================================
% =             colors                =
% =====================================

%\definecolor{headerbg}{HTML}{531253}
\definecolor{headerbg}{HTML}{4E148C}
\definecolor{columnbg}{HTML}{DDF5FF}
\definecolor{underline}{HTML}{2C0735}
\definecolor{fadedtext}{HTML}{000000}


% =====================================
% =            Variables              =
% =====================================
%
% lc = left column
% rc = right column

\def\cv@rcrightmargin{9}
\def\cv@lcrightmargin{2}
\def\cv@lctextyshift{-8.5}
%\def\cv@rctextwidth{10.5}
\def\cv@lctextwidth{5.4}
\def\cv@rctextyshift{-6.5}

\pgfmathsetmacro{\cv@rctextwidth}{\paperwidth/1cm - 1.2 - 9}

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
    \rightmargin = 1.2; % why is it not in cm
    \lctextrightmargin = \rightmargin + 0.5;
    \lctopmargin = -0.75; 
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
 \textbox{\cv@rcrightmargin cm}{-1.5cm}{\cv@rctextwidth cm}{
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
 \textbox{\cv@rcrightmargin cm}{\cv@rctextyshift cm}{\cv@rctextwidth cm}{
 	% ligne sur le côté ??? 
  #1
  }
}

\newenvironment{cvexperience}{
 	\cvtitle{Experience}{underline}
  }{}

\newcommand{\leftcolumn}[1]{
  \textbox{\cv@lcrightmargin cm}{\cv@lctextyshift cm}{\cv@lctextwidth cm}{
        #1
  }
}

\newenvironment{cvlanguage}{
  \cvtitle{Languages}{underline}
    \begin{tabular}{l c l}
  }{
    \end{tabular}
  }


\newenvironment{cvtaglist}[1]{%
  \cvtitle{#1}{underline}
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
  \cvtitle{References}{underline}
}{}


\newcommand{\cvtag}[1]{% 
  \tikz[baseline]\node[
    anchor=base,
    draw=underline,
    rounded corners=2pt,
    inner xsep=2pt,
    inner ysep=4pt,
    text height=5pt,
    text depth=0pt
  ]{#1};%
  \hspace{2pt}%
}


\newenvironment{cveducation}{
  \cvtitle{Education}{underline}
}{}

\newenvironment{aboutme}{
  \cvtitle{About Me}{underline}
  \begin{small}
  }{\end{small}}

\newenvironment{cvprojects}{
  % Projets + Thesis
  \cvtitle{Projects}{underline}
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
  \tikz[baseline=0pt]{\draw[dashed, line width=1pt, color=underline] (0,0)--(\linewidth,0); }\par
  \vspace{.2cm}
  }

\newcommand{\educationitem}[5]{
  % #1 Name
  % #2 What
  % #3 Date 
  % #4 Where
  % #5 Description
  \raggedright
  {\textbf{#1}} \\
  \begin{small}
  #2 \\
  \vspace{0.2cm}
  %\begin{tabular}{p{5pt} l}
  %  \faCalendar & #3 \\
  %  \faMapMarker & #4 \\
  %\end{tabular} \par
  #3 \par 
  #4 \par
  \end{small}
  \vspace{-5pt}
  \noindent
  \tikz[baseline=0pt]{\draw[dashed, line width=1pt, color=underline] (0,0)--(\linewidth,0); }\par
  \vspace{.2cm}
}


% Experiences
\newcommand{\experienceitem}[5]{ 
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
  \tikz[baseline=0pt]{\draw[dashed, line width=1pt, color=underline] (0,0)--(\linewidth,0); }\par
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
    \coordinate (A) at ($(current page.north west)+(\rightmargin * 1cm, \lctopmargin)$); 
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
