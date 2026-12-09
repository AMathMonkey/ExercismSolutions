package Anagram;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<match_anagrams>;

sub match_anagrams($subject, $candidates) {
    my $norm = fc $subject;
    my $sorted = join '', sort split //, $norm;
    [grep {
        my $norm_word = fc;
        $norm_word ne $norm and (join '', sort split //, $norm_word) eq $sorted
    } $candidates->@*]
}

1;
