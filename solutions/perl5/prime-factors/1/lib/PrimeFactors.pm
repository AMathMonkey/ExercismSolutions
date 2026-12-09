package PrimeFactors;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<factors>;

sub factors($number) {
    my @result;
    while ($number > 1) {
        foreach my $i (2 .. $number) {
            if ($number % $i == 0) {
                push @result, $i;
                $number /= $i;
                last;
            }
        }
    }
    return \@result;
}

1;
