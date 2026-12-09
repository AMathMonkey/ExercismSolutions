using System;
using System.Collections.Generic;
using System.Linq;

public static class ScrabbleScore
{
    static Dictionary<char, int> Mappings;
    
    static ScrabbleScore() 
    {
        Mappings = new Dictionary<char, int>();
        foreach (char c in "aeioulnrst") Mappings.Add(c, 1);
        foreach (char c in "dg") Mappings.Add(c, 2);
        foreach (char c in "bcmp") Mappings.Add(c, 3);
        foreach (char c in "fhvwy") Mappings.Add(c, 4);
        Mappings.Add('k', 5);
        foreach (char c in "jx") Mappings.Add(c, 8);
        foreach (char c in "qz") Mappings.Add(c, 10);
    }
    
    public static int Score(string input) => input.Select(c => Mappings[Char.ToLower(c)]).Sum();
}