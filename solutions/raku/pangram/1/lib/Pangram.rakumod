unit module Pangram;

sub is-pangram ($sentence) is export {
    $sentence.lc.comb.grep(/<[a .. z]>/).unique.elems == 26
}
