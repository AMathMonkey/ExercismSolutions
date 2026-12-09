unit module NucleotideCount;

sub nucleotide-count ($strand) is export {
    my %result = {:A(0), :C(0), :G(0), :T(0)};
    for $strand.comb {
        die 'Invalid nucleotide in strand' unless %result{$_}:exists;
        ++%result{$_}
    }
    %result
}
