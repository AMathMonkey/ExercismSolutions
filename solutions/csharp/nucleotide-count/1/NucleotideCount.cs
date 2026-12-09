using System;
using System.Collections.Generic;

public static class NucleotideCount
{
    public static IDictionary<char, int> Count(string sequence)
    {
        var result = new Dictionary<char, int>() {
            ['A'] = 0,
            ['C'] = 0,
            ['G'] = 0,
            ['T'] = 0
        };
        foreach (char c in sequence) {
            if (result.TryGetValue(c, out int i)) result[c] = i + 1;
            else throw new ArgumentException(c.ToString());
        }
        return result;
    }
}