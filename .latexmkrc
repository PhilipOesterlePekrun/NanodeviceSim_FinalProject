# Run 'latexmk' from the repository root.
@default_files = ('presentation.tex');
$pdf_mode = 1;
$out_dir = 'build';
$pdflatex = 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
