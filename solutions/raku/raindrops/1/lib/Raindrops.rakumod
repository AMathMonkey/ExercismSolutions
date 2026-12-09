unit module Raindrops;

my @mappings = [
    :Pling(3),
    :Plang(5),
    :Plong(7),
];

sub raindrop ($num) is export {
    my $result = '';
    for @mappings -> $pair {
        $result ~= $pair.key if $num %% $pair.value
    }
    $result || $num.Str
}
