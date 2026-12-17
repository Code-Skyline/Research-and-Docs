$pdf_mode = 1;
$out_dir = 'build';

# When VS Code opens the parent workspace, LaTeX Workshop passes the source
# directory explicitly. Redirect just that pair, preserving custom build paths.
use Cwd qw(getcwd);
my $root = getcwd();
if ((grep { $_ eq "-outdir=$root" } @ARGV) &&
    (grep { $_ eq "-auxdir=$root" } @ARGV)) {
    s/^-((?:out|aux)dir)=\Q$root\E$/-$1=build/ for @ARGV;
}

# Publish the PDF after a successful build. Keep SyncTeX beside the build copy.
$success_cmd = 'if [ -f %Z%R.pdf ] && ! [ %Z%R.pdf -ef %R.pdf ]; then cp %Z%R.pdf %R.pdf; fi' if -f 'main.tex';
