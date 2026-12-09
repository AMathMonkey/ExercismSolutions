package MatchingBrackets;

use v5.40;

use List::Util qw<any>;
use Exporter qw<import>;
our @EXPORT_OK = qw<has_matching_brackets>;

my %mappings = (
    '[' => ']',
    '(' => ')',
    '{' => '}',
);

sub has_matching_brackets($text) {
    my @stack;
    foreach my $c (split //, $text) {
        if (my $corresponding = $mappings{$c}) {
            push @stack, $corresponding;
        } elsif (any {$_ eq $c} values %mappings) {
            return false if $c ne pop @stack;
        }
    }
    return @stack == 0;
}

1;
