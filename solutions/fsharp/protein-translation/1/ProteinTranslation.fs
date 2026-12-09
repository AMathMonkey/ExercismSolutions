module ProteinTranslation

let mappings = dict[
    "AUG", "Methionine";
    "UUU", "Phenylalanine";
    "UUC", "Phenylalanine";
    "UUA", "Leucine";
    "UUG", "Leucine";
    "UCU", "Serine";
    "UCC", "Serine";
    "UCA", "Serine";
    "UCG", "Serine";
    "UAU", "Tyrosine";
    "UAC", "Tyrosine";
    "UGU", "Cysteine";
    "UGC", "Cysteine";
    "UGG", "Tryptophan";
    "UAA", "STOP";
    "UAG", "STOP";
    "UGA", "STOP";
]

let proteins : (string -> list<string>) =
    Seq.chunkBySize 3 >>
    Seq.map (fun x -> mappings.[new string(x)]) >>
    Seq.takeWhile (fun x -> x <> "STOP") >>
    Seq.toList
