@ECHO OFF
SETLOCAL
SET DOCUMENT=document
SET LATEXMK=latexmk -pdf -bibtex -silent

IF [%1] == [] GOTO default
IF [%1] == [document] GOTO document
IF [%1] == [clean] GOTO clean
GOTO :EOF

:default
:document
ECHO build document
%LATEXMK% %DOCUMENT%
IF NOT DEFINED makeall (GOTO :EOF)

:clean
ECHO clean up
%LATEXMK% -C
DEL /F pdfa.xmpi 2>nul
DEL /F %DOCUMENT%-blx.bib 2>nul
GOTO :EOF
