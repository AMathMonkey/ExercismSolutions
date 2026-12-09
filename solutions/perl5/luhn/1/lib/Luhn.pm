package Luhn;

use v5.38;

use Exporter qw<import>;
our @EXPORT_OK = qw<is_luhn_valid>;

sub is_luhn_valid ($number) {
    $number =~ /^[0-9 ]+$/ or return 0;
    my @digits = ($number =~ /[0-9]/g);
    @digits > 1 or return 0;
    my $sum = 0;
    for (my $i = $#digits; $i >= 0; --$i) {
        if (($#digits - $i) % 2 != 0) {
            my $digit = $digits[$i] * 2;
            $sum += $digit - ($digit > 9 ? 9 : 0);
        } else {
            $sum += $digits[$i];
        }
    }
    $sum % 10 == 0
}
