package Sieve;

use v5.38;

use Exporter qw<import>;
our @EXPORT_OK = qw<find_primes>;

sub find_primes ($limit) {
    my @is_prime;
    push @is_prime, 1 for (0 .. $limit);
    for (2 .. $limit) {
        next unless $is_prime[$_];
        for (my $step = $_ * 2; $step <= $limit; $step += $_) {
            $is_prime[$step] = 0;
        }
    }
    my @result;
    for (2 .. $limit) {
        push @result, $_ if $is_prime[$_]
    }
    \@result
}
