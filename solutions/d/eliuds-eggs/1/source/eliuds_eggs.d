module eliuds_eggs;

pure int eggCount(int number) {
    int result = 0;
    while (number > 0) {
        result += number & 1;
        number >>= 1;
    }
    return result;
}

unittest {
    immutable int allTestsEnabled = 0;

    // 0 eggs
    assert(eggCount(0) == 0);

    static if (allTestsEnabled) {
        // 1 egg
        assert(eggCount(16) == 1);

        // 4 eggs
        assert(eggCount(89) == 4);

        // 13 eggs
        assert(eggCount(2_000_000_000) == 13);
    }

}
