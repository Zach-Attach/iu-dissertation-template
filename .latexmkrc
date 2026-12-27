# Always use XeLaTeX, even if an editor asks latexmk for pdfLaTeX.
$pdf_mode = 5;
$pdflatex = 'xelatex %O %S';

# TeX Live's Biber cannot unpack itself with some versions of Apple's developer tools,
# so on a Mac do it here. If this does not work, the usual Biber is used.
if ($^O eq 'darwin') {
    use File::Temp;
    chomp(my $source = `command -v biber`);
    chomp(my $arch = `uname -m`);
    our $biber_dir = File::Temp->newdir();
    $biber = "$biber_dir/biber %O %S"
        if $source && system("lipo '$source' -thin $arch -output '$biber_dir/biber' 2>/dev/null") == 0;
}
