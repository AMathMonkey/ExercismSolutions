module pangram;

import std.array : array;
import std.algorithm : filter, sort, uniq, count;
import std.string : toLower;
import std.ascii : isAlpha;

bool isPangram(string input) {
    bool[char] set;
    foreach (c; input.toLower) if (c.isAlpha) set[c] = true;
    return set.length == 26;
}

unittest
{
    immutable int allTestsEnabled = 0;

    // Empty sentence
    assert(!isPangram(""));

    static if (allTestsEnabled)
    {
        // Perfect lower case
        assert(isPangram("abcdefghijklmnopqrstuvwxyz"));

        // Only lower case
        assert(!isPangram("the quick brown fish jumps over the lazy dog"));

        // Missing the letter 'x'
        assert(!isPangram("a quick movement of the enemy will jeopardize five gunboats"));

        // Missing the letter 'h'
        assert(!isPangram("five boxing wizards jump quickly at it"));

        // With underscores
        assert(isPangram("the_quick_brown_fox_jumps_over_the_lazy_dog"));

        // With numbers
        assert(isPangram("the 1 quick brown fox jumps over the 2 lazy dogs"));

        // Missing letters replaced by numbers
        assert(!isPangram("7h3 qu1ck brown fox jumps ov3r 7h3 lazy dog"));

        // Mixed case and punctuation
        assert(isPangram("\"Five quacking Zephyrs jolt my wax bed\""));

        // a-m and A-M are 26 different characters but not a pangram
        assert(!isPangram("abcdefghijklm ABCDEFGHIJKLM"));
    }
}
