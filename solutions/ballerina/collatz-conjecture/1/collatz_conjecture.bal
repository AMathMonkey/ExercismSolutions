# Returns the number of steps required to reach 1.
#
# + n - number
# + return - number of steps
function collatzSteps(int n) returns int|error {
    if n < 1 {
        return error("Only positive integers are allowed");
    }
    int n1 = n;
    int res = 0;
    while n1 > 1 {
        if n1 % 2 == 0 {
            n1 /= 2;
        } else {
            n1 = n1 * 3 + 1;
        }
        res += 1;
    }
    return res;
}
