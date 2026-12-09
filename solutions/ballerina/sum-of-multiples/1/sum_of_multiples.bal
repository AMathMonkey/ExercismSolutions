# Find the unique multiples of the given factors that are less than the limit.
# Return the sum of the multiples.
#
# + factors - an array of integers
# + 'limit - the upper limit of the multiples
# + return - the sum of the multiples
public function sum(int[] factors, int 'limit) returns int {
    map<()> nums = {};
    foreach int i in factors {
        if i < 1 {continue;}
        int i1 = i;
        while i1 < 'limit {
            nums[i1.toString()] = ();
            i1 += i;
        }
    }
    int sum = 0;
    foreach string i in nums.keys() {
        sum += checkpanic int:fromString(i);
    }
    return sum;
}
