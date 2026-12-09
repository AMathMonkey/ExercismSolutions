module two_fer;

import std.conv : text;

string twoFer(string name = "you") => text("One for ", name, ", one for me.");

unittest
{
    immutable int allTestsEnabled = 0;

    // No name given
    assert(twoFer() == "One for you, one for me.");

    static if (allTestsEnabled)
    {
        // A name given
        assert(twoFer("Alice") == "One for Alice, one for me.");

        // Another name given
        assert(twoFer("Bob") == "One for Bob, one for me.");
    }

}
