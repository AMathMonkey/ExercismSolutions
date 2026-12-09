package Allergies;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<allergic_to list_allergies>;

my @allergies = qw(
    eggs
    peanuts
    shellfish
    strawberries
    tomatoes
    chocolate
    pollen
    cats
);

sub allergic_to($item, $score) {
    foreach my $i (0 .. $#allergies) {
        if ($allergies[$i] eq $item) {
            return $score & (1 << $i);
        }
    }
    return 0;
}

sub list_allergies($score) {
    my @result;
    foreach my $i (0 .. $#allergies) {
        push @result, $allergies[$i] if $score & (1 << $i);
    }
    return \@result;
}

1;
