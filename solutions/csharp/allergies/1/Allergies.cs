using System;
using System.Collections.Generic;
using System.Linq;

[Flags]
public enum Allergen {
    Eggs = 1,
    Peanuts = 2,
    Shellfish = 4,
    Strawberries = 8,
    Tomatoes = 16,
    Chocolate = 32,
    Pollen = 64,
    Cats = 128
}

public class Allergies {
    private ISet<Allergen> _allergies;
    
    public Allergies(int mask) {
        var maskA = (Allergen) mask;
        _allergies = Enum.GetValues<Allergen>().Where(a => maskA.HasFlag(a)).ToHashSet();
    }

    public bool IsAllergicTo(Allergen allergen) => _allergies.Contains(allergen);

    public Allergen[] List() => _allergies.Order().ToArray();
}