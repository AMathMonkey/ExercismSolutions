unit module SecretHandshake;

my constant @actions = ['wink', 'double blink', 'close your eyes', 'jump'];

sub handshake ($number) is export {
    my @result = gather for @actions.kv -> $i, $s {
        take $s if $number +& (1 +< $i)
    }
    $number +& (1 +< 4) ?? @result.reverse !! @result 
}
