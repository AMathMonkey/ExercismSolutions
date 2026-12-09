public function isPangram(string sentence) returns boolean {
    map<()> letters = {};
    foreach string c in sentence.toLowerAscii() {
        if c.matches(re`[a-z]`) {
            letters[c] = ();
        }
    }
    return letters.length() == 26;
}
