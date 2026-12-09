public function square(int n) returns float|error =>
    n < 1 || n > 64 ? error("Invalid square") : 2f.pow(<float>(n - 1));

public function total() returns float {
    float sum = 0f;
    foreach int i in int:range(1, 65, 1) {
        sum += checkpanic square(i);
    }
    return sum;
}
