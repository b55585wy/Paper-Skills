# latexmkrc — Hot-compile configuration for AAAI paper
# Usage: latexmk -pvc main.tex  (continuous preview mode)

# Compiler: XeLaTeX with shell-escape and synctex
$xelatex = 'xelatex -shell-escape -synctex=1 -interaction=nonstopmode %O %S';

# Use XeLaTeX as the PDF generator (5 = xelatex)
$pdf_mode = 5;

# Bibliography: biber (change to 1 for bibtex)
$biber = 'biber %O %S';
$bibtex_use = 2;

# Clean up auxiliary files on `latexmk -c`
$clean_ext = 'bbl nav snm vrb run.xml synctex.gz';

# Continuous preview: auto-recompile on file change
# (activated by -pvc flag on command line)
$preview_continuous_mode = 1;

# Preview command (uncomment one for your platform):
# $pdf_previewer = 'start %S';           # Windows
# $pdf_previewer = 'open %S';            # macOS
# $pdf_previewer = 'xdg-open %S';        # Linux
