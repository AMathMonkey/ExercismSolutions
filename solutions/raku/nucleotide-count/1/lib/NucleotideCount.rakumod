unit module NucleotideCount;

my $valid = Set.new(<A C T G>);

sub nucleotide-count ($strand) is export {
    my $result = BagHash.new;
    for $strand.comb -> $char {
        die "Invalid nucleotide in strand" unless $char (elem) $valid;
        $result.add: $char;
    }
    $result.Bag
}
