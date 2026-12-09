pub fn primes_up_to(upper_bound: u64) -> Vec<u64> {
    let mut marks = vec![false; upper_bound as usize + 1];
    for i in 2 .. upper_bound as usize + 1 {
        if marks[i] {continue;}
        for n in (i * 2 ..= upper_bound as usize).step_by(i) {
            marks[n] = true;
        }
    }
    (2 ..= upper_bound).filter(|&n| !marks[n as usize]).collect()
}
