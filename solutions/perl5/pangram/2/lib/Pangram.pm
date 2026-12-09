package Pangram;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<is_pangram>;

sub is_pangram ($text) {
    my %letters;
    foreach my $c (split '', lc $text) {
        say $c;
        $letters{$c} = undef if $c =~ /[a-z]/
    }
    return keys %letters == 26
}

1;
