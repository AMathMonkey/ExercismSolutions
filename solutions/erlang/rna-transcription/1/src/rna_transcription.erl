-module(rna_transcription).

-export([to_rna/1]).

to_rna(Strand) -> [complement(C) || C <- Strand].

complement($G) -> $C;
complement($C) -> $G;
complement($T) -> $A;
complement($A) -> $U.
