package KindergartenGarden;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<plants>;

sub plants ($diagram, $student) {
    my %plants = (
        C => 'clover',
        G => 'grass',
        R => 'radishes',
        V => 'violets',
    );
    my @lines = split "\n", $diagram;
    my $offset = ord($student) - ord('A');
    my @result;
    for (0..3) {
        push @result, $plants{substr($lines[$_ > 1 ? 1 : 0], $offset * 2 + $_ % 2, 1)}
    }
    return \@result
}

1;
