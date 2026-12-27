$pdf_mode = 5; # Use XeLaTeX.

# On macOS, use the project wrapper for TeX Live's universal Biber executable.
$biber = 'sh scripts/run-biber.sh %O %S' if $^O eq 'darwin';
