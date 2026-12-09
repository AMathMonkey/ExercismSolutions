# Declare package 'Bob'
package Bob;

use v5.40;

use Exporter qw<import>;
our @EXPORT_OK = qw<hey>;

sub hey ($msg) {
    $msg = trim($msg);
    return 'Fine. Be that way!' unless length $msg;
    my $yelling = $msg =~ /[A-Z]/ && $msg !~ /[a-z]/;
    my $question = $msg =~ /\?$/;
    if ($question && $yelling) {
        return q{Calm down, I know what I'm doing!};
    } elsif ($question) {
        return 'Sure.';
    } elsif ($yelling) {
        return 'Whoa, chill out!';
    } else {
        return 'Whatever.'
    }
}

1;
