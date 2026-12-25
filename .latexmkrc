# latexmk configuration.  Run latexmk from the repository root.
#
#   latexmk                     minden téma újraépítése
#   latexmk src/01-....tex      egyetlen téma
#   latexmk -pvc src/01-....tex folyamatos újraépítés
#   latexmk -c                  segédfájlok törlése (a PDF-ek megmaradnak)
#   latexmk -C                  segédfájlok és PDF-ek törlése

# ---------- Engine ----------
# XeLaTeX: a preambulum fontspec-et és polyglossia magyar modult használ.
$pdf_mode = 5;
$dvi_mode = 0;
$postscript_mode = 0;
$xelatex = 'xelatex -interaction=nonstopmode -file-line-error %O %S';

# ---------- Directories ----------
# Végleges PDF-ek: a repó gyökere.  Segédfájlok (aux, log, fls, out, fdb): build/.
$out_dir = '.';
$aux_dir = 'build';

# A src/ alatti fájlok a lib/ alatti preamble.tex és macros.tex fájlokat
# \input paranccsal érik el, ezért a lib/ bekerül a TEXINPUTS útvonalba.
ensure_path('TEXINPUTS', 'lib//');

# ---------- Default targets ----------
# Csupasz `latexmk` esetén minden téma. A lib/ alatti sablon és stíluspróba
# nem téma, ezért csak külön megadva fordul.
@default_files = ('src/*.tex');

# ---------- Cleanup ----------
$clean_ext = 'synctex.gz run.xml bbl xdv';
