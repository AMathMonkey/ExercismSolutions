package Hamming;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<hamming_distance>;

sub hamming_distance ($strand1, $strand2) {
    my $len = length $strand1;
    my $res = 0;
    die 'strands must be of equal length' unless $len == length $strand2;
    return grep {
        substr($strand1, $_, 1) ne substr($strand2, $_, 1);
    } (0 .. $len - 1);
}

1;
