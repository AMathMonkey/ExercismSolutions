use std::collections::HashSet;

pub fn sum_of_multiples(limit: u32, factors: &[u32]) -> u32 {
    let mut nums = HashSet::<u32>::new();
    for &f in factors.iter().filter(|&&f| f > 0) {
       for f1 in (f .. limit).step_by(f as usize) {
           nums.insert(f1);
       }
    }
    nums.into_iter().sum()
}
