package ETL;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<transform>;

sub transform ($data) {
    my %res;
    while (my ($score, $letters) = each $data->%*) {
        $res{(lc)} = $score foreach $letters->@*
    }
    return \%res;
}

1;
