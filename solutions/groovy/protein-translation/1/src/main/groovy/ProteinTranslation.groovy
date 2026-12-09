class ProteinTranslation {

    static mappings = [
        AUG: "Methionine",
        UUU: "Phenylalanine",
        UUC: "Phenylalanine",
        UUA: "Leucine",
        UUG: "Leucine",
        UCU: "Serine",
        UCC: "Serine",
        UCA: "Serine",
        UCG: "Serine",
        UAU: "Tyrosine",
        UAC: "Tyrosine",
        UGU: "Cysteine",
        UGC: "Cysteine",
        UGG: "Tryptophan",
        UAA: "STOP",
        UAG: "STOP",
        UGA: "STOP",
    ]

    static proteins(strand) {
        strand.collect().collate(3).collect{mappings[it.join()]}.takeWhile{it != "STOP"}
    }
}