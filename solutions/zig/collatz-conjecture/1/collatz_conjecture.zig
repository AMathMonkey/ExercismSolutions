pub const ComputationError = error {IllegalArgument};

pub fn steps(number: usize) anyerror!usize {
    if (number < 1) return ComputationError.IllegalArgument;
    var nSteps: usize = 0;
    var n = number;
    return while (n != 1) : (nSteps += 1) {
        n = if (n % 2 == 0) n / 2 else 3 * n + 1;
    } else nSteps;
}
