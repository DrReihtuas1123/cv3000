
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}[My custom CV]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt, a4paper]{article}

\RequirePackage{geometry}
\geometry{bottom=2cm, top=2cm, right=2cm, left=2cm}


\RequirePackage{pstricks}
\RequirePackage{hyperref}

\setlength{\parindent}{0pt}

\RequirePackage{hyperref}
\hypersetup{
  hidelinks
}

\RequirePackage{float}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{tabularx}
\RequirePackage{array}
\RequirePackage{fontawesome}
\RequirePackage{tikz}

% Colors 
%
\definecolor{cv1}{HTML}{33032F}
\definecolor{cv2}{HTML}{531253}
\definecolor{cv3}{HTML}{9FA4C4}
\definecolor{cv4}{HTML}{B3CDD1}
\definecolor{cv5}{HTML}{F3DE8A}

%%%%%%%

\newcommand{\name}[1]{\def\cv@name{#1}}
\newcommand{\address}[1]{\def\cv@address{#1}}
\newcommand{\phone}[1]{\def\cv@phone{#1}}
\newcommand{\email}[1]{\def\cv@email{#1}}
\newcommand{\linkedin}[1]{\def\cv@linkedin{#1}}
\newcommand{\website}[1]{\def\cv@website{#1}}
\newcommand{\photo}[1]{\def\cv@photo{#1}}

\newcommand{\cv@contactline}[1]{%
    \ifstrempty{#1}{}{#1}%
}


%%%

% ==========================================
% CIRCULAR PROFILE PHOTO
% ==========================================

\newcommand{\cvphoto}[1]{%
  \begin{tikzpicture}[]
        \def\photosize{4cm}

        % Circular photo
        \clip (0,0) circle (2cm);
        \node at (0,0) {
            \includegraphics[
                width=\photosize,
                height=\photosize
            ]{#1}
        };

        % Circular border
        \draw[
            color=cv2,
            line width=.2cm
        ] (0,0) circle (2cm);

    \end{tikzpicture}%
}

% Identity

\newcommand{\makeidentity}{%

    \noindent
    \begin{tabularx}{\textwidth}{
        @{}
        >{\centering\arraybackslash}m{0.23\textwidth}
        @{\hspace{0.04\textwidth}}
        >{\raggedright\arraybackslash}X
        @{}
    }

        % Photo
        \ifstrempty{\cv@photo}
            {}
            {\cvphoto{\cv@photo}}
        &
        % Personal information
        {
            {\Huge\bfseries \cv@name}\par
            \vspace{0.3cm}
            
            \begin{tabular}{p{5pt} l}
              \textcolor{cv3}{\faMapMarker} & \cv@contactline{\cv@address} \\
              \textcolor{cv4}{\faPhone} & \href{tel:\cv@phone}{\cv@contactline{\cv@phone}} \\
              \textcolor{cv5}{\faEnvelope} & \href{mailto:\cv@email}{\cv@contactline{\cv@email}}\\
              &\cv@contactline{\cv@linkedin}\\
              &\cv@contactline{\cv@website}
            \end{tabular}
        }

    \end{tabularx}
}


% Titles 
\renewcommand{\title}[1]{
  {\Large\bfseries #1}\\
  {\color{cv2}\rule{\linewidth}{3pt}}\par
  \vspace{0.1cm}
}

% About Me
\newcommand{\aboutme}[1]{
  \title{About Me}
  #1
  }
