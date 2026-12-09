#[derive(Debug, PartialEq, Eq)]
pub enum Comparison {
    Equal,
    Sublist,
    Superlist,
    Unequal,
}

pub fn sublist<T: PartialEq>(first_list: &[T], second_list: &[T]) -> Comparison {
    let l1 = first_list.len();
    let l2 = second_list.len();
    let diff = l1 as i32 - l2 as i32;
    if diff > 0 {
        for i in 0..=(diff as usize) {
            if &first_list[i..i+l2] == second_list {
                return Comparison::Superlist;
            }
        }
    } else if diff < 0 {
        for i in 0..=(-diff as usize) {
            if &second_list[i..i+l1] == first_list {
                return Comparison::Sublist;
            }
        }
    } else if first_list == second_list {
        return Comparison::Equal;
    } 
    return Comparison::Unequal;
}
