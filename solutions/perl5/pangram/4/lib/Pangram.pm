package Pangram;

use v5.40;
use List::Util qw(uniq);

use Exporter qw<import>;
our @EXPORT_OK = qw<is_pangram>;

sub is_pangram ($text) {
    return 26 == uniq grep {$_ =~ /[a-z]/} split '', lc $text;
}

1;
