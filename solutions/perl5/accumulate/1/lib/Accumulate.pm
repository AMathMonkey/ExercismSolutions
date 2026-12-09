package Accumulate;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<accumulate>;

sub accumulate ( $list, $func ) {
    my @result;
    push(@result, $func->($_)) foreach $list->@*;
    return \@result;
}

1;
