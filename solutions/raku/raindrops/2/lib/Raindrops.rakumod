unit module Raindrops;

my @mappings = [
    :Pling(3),
    :Plang(5),
    :Plong(7),
];

sub raindrop ($num) is export {
    gather for @mappings>>.kv -> ($k, $v) {
        take $k if $num %% $v
    }.join || $num.Str
}
