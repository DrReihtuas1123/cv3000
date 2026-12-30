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

\RequirePackage{tikz}
\usetikzlibrary{math}
\usetikzlibrary{calc}

\setlength{\parindent}{0pt}

\RequirePackage{hyperref}
\hypersetup{
  hidelinks
}

% =====================================
% =             colors                =
% =====================================

\definecolor{headerbg}{HTML}{531253}
\definecolor{columnbg}{HTML}{857C8D}
\definecolor{text1}{HTML}{A5D8FF}
\definecolor{fadedtext}{HTML}{857C8D}


% =====================================
% =            Variables              =
% =====================================

\newcommand{\definetikzvar}{
  \tikzmath{
    \r = 3.5;
    \lcwidth = 2 * \r;
    \lcheight = 15;
    \photoborderradius = 3;
    \photoborderwidth = 0.3;
    \photozoom = 3;
    \photoradius = \r+\photozoom;
    \headerheight = 6;
    \rightmargin = 35; % why is it not in cm
    \lctopmargin = -0.75; % lc=left column
    \borderradius = 1;
    \photobgheight = 10;
  }
}
\newcommand{\name}[1]{\def\cv@name{#1}}
\newcommand{\address}[1]{\def\cv@address{#1}}
\newcommand{\phone}[1]{\def\cv@phone{#1}}
\newcommand{\email}[1]{\def\cv@email{#1}}
\newcommand{\photo}[1]{\def\cv@photo{#1}}
\newcommand{\position}[1]{\def\cv@position{#1}}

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
 \textbox{9cm}{-1.5cm}{9cm}{
	{\Huge \bfseries \textcolor{white}{\uppercase{\cv@name}}} \\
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
  \vspace{0.1cm}
  {\large\textbf{\uppercase{#1}}}\par 
  \vspace{-7pt}
  {\color{#2}\rule{\linewidth}{2pt}}\par 
  \vspace{0.1cm}
}

\newcommand{\cvexperience}[1]{
 \textbox{9cm}{-6.5cm}{10cm}{
 	\cvtitle{Experience}{text1}
 	% ligne sur le côté ??? 
  #1
  }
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
      \begin{tabular}{p{1pt} p{6cm} p{1pt} p{2cm}}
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
    \coordinate(C) at ($(A) - (0,7cm)$);
      
    \fill[headerbg]  ($(current page.north west)+(0,0)$) --  ($(current page.north east)+(0,0)$) -- ($(current page.north east)+(0,-\headerheight)$) -- ($(current page.north west)+(0,-\headerheight)$) --cycle ;  
      
    % Column Background
    \rectroundangles{C}{\lcwidth}{\lcheight}{\borderradius}

    %\node at (A) {$A$};
    \fill[white] (B) circle (\photoborderradius + \photoborderwidth);
    
    \clip (B) circle (\photoborderradius);
      \node at (B) {
        \includegraphics[width=\photoradius cm, height= \photoradius cm]{emile.jpg}
    };
  \end{tikzpicture}
}
