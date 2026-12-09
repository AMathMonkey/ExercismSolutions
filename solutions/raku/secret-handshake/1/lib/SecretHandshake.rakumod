unit module SecretHandshake;

my @mappings = ['wink', 'double blink', 'close your eyes', 'jump'];

sub handshake ($number) is export {
    my @result = gather for @mappings.kv -> $i, $s {
        take $s if ($number +& (1 +< $i)) > 0
    }
    ($number +& (1 +< 4)) > 0 ?? @result.reverse !! @result 
}
