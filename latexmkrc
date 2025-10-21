# LaTeX processing configuration for Japanese documents
$latex = 'uplatex -interaction=nonstopmode -synctex=1 -kanji=utf8 %O %S';
$bibtex = 'pbibtex %O %B';
$dvipdf = 'dvipdfmx -f ptex-ipaex.map %O -o %D %S';
$makeindex = 'mendex %O -o %D %S';

# Clean up auxiliary files after compilation
$clean_ext = 'nav snm log aux dvi fls fdb_latexmk bbl blg synctex.gz';

# Compilation settings
$bibtex_use = 2;  # Automatically run bibtex if needed
$pdf_mode = 3;    # Use uplatex + dvipdf mode
$preview_mode = 0;
$max_repeat = 5;  # Allow up to 5 repetitions
