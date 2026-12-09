public function transform(map<string[]> old) returns map<int> {
    map<int> result = {};
    foreach var [score, letters] in old.entries() {
        int iScore = checkpanic int:fromString(score);
        foreach string letter in letters {
            result[letter.toLowerAscii()] = iScore;
        }
    }
    return result;
}
