using System;
using System.Linq;
using System.Collections.Generic;

public static class ProteinTranslation
{
    static Dictionary<String, String> MAPPINGS = new Dictionary<String, String>
    {
        {"AUG", "Methionine"},
        {"UUU", "Phenylalanine"},
        {"UUC", "Phenylalanine"},
        {"UUA", "Leucine"},
        {"UUG", "Leucine"},
        {"UCU", "Serine"},
        {"UCC", "Serine"},
        {"UCA", "Serine"},
        {"UCG", "Serine"},
        {"UAU", "Tyrosine"},
        {"UAC", "Tyrosine"},
        {"UGU", "Cysteine"},
        {"UGC", "Cysteine"},
        {"UGG", "Tryptophan"},
        {"UAA", "STOP"},
        {"UAG", "STOP"},
        {"UGA", "STOP"},
    };
    
    public static string[] Proteins(string strand)
    {
        var result = new LinkedList<String>();
        foreach (char[] codon in strand.Chunk(3)) 
        {
            var mapping = MAPPINGS[new String(codon)];
            if (mapping == "STOP") break;
            result.AddLast(mapping);
        }
        return result.ToArray();
    }
}