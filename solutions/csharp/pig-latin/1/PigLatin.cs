using System;
using System.Linq;
using System.Text;
using System.Collections.Generic;

public static class PigLatin {
    
    private static ISet<string> vowelsAndY = new HashSet<string>{"y"};
    private static ISet<string> initialVowelSounds = new HashSet<string>{"xr", "yt"};
    
    static PigLatin() {
        var vowels = new HashSet<string>("aeiou".ToCharArray().Select(Char.ToString));
        vowelsAndY.UnionWith(vowels);
        initialVowelSounds.UnionWith(vowels);
    }
    
    public static string Translate(string phrase) =>
        String.Join(" ", phrase.Split(" ").Select(TranslateWord));

    private static string GetInitConsonants(string word) {
        var result = new StringBuilder();
        for (int i = 0; i < word.Length; ++i) {
            string c = word.Substring(i, 1);
            if (vowelsAndY.Contains(c)) break;
            result.Append(c);
        }
        return result.ToString();
    }

    private static string TranslateWord(string word) {
        if (initialVowelSounds.Any(s => word.StartsWith(s))) return word + "ay";
        var initConsonants = GetInitConsonants(word);
        var restOfWord = word.Substring(initConsonants.Length);
        if (restOfWord.StartsWith("u") && initConsonants.EndsWith("q"))
            return restOfWord.Substring(1) + initConsonants.Substring(0, initConsonants.Length - 1) + "quay";
        if (initConsonants.Length == 0 && restOfWord.StartsWith("y")) 
            return restOfWord.Substring(1) + "yay";
        return restOfWord + initConsonants + "ay";
    }
}
