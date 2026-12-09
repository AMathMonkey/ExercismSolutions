package ArmstrongNumbers;

use v5.40;

use bignum;

use Exporter qw<import>;
our @EXPORT_OK = qw<is_armstrong_number>;

sub is_armstrong_number($number) {
    my $len = length $number;
    my $sum = 0;
    foreach my $digit (split //, $number) {
        $sum += Math::BigInt->from_dec($digit) ** $len;
    }
    say $sum;
    return $sum == $number;
}

1;
