# Build main.tex with pdfLaTeX + BibTeX (see README.md).
# Used by both the Cursor LaTeX Workshop recipe and a plain `latexmk` in the terminal.
@default_files = ('main.tex');
$pdf_mode = 1;
$bibtex_use = 1;
$pdflatex = 'pdflatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
