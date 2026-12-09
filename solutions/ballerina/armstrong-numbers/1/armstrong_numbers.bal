public function isArmstrongNumber(int number) returns boolean {
    string s = number.toString();
    int len = s.length();
    float total = 0f;
    foreach string c in s {
        float d = checkpanic float:fromString(c);
        total += d.pow(<float>len);
    }
    return <int>total == number;
}
