package ArmstrongNumbers;

use v5.40;

use bignum;
use List::Util qw(reduce);

use Exporter qw<import>;
our @EXPORT_OK = qw<is_armstrong_number>;

sub is_armstrong_number($number) {
    my $len = length $number;
    return $number == reduce {$a + ($b + 0) ** $len} 0, split //, $number;
}

1;
