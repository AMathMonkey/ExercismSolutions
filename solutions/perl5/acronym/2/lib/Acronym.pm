package Acronym;

use v5.42;

use Exporter qw<import>;
our @EXPORT_OK = qw<abbreviate>;

sub abbreviate ($phrase) {
    my @words = split /-| /, $phrase;
    return join '', map { /[A-Za-z]/ && uc $& } @words;
}

1;
