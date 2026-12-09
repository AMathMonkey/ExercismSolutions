use std::collections::HashMap;

#[derive(Debug)]
pub enum Category {
    Ones,
    Twos,
    Threes,
    Fours,
    Fives,
    Sixes,
    FullHouse,
    FourOfAKind,
    LittleStraight,
    BigStraight,
    Choice,
    Yacht,
}

type Dice = [u8; 5];

fn sum_count(dice: Dice, num: u8) -> u8 {
    dice.into_iter().filter(|&i| i == num).sum()
}

fn counts(dice: &Dice) -> HashMap<u8, u8> {
    let mut result = HashMap::new();
    for &i in dice {
        result.entry(i).and_modify(|v| *v += 1).or_insert(1);
    }
    result
} 

pub fn score(mut dice: Dice, category: Category) -> u8 {
    match category {
        Category::Ones => sum_count(dice, 1),
        Category::Twos => sum_count(dice, 2),
        Category::Threes => sum_count(dice, 3),
        Category::Fours => sum_count(dice, 4),
        Category::Fives => sum_count(dice, 5),
        Category::Sixes => sum_count(dice, 6),
        Category::FullHouse => {
            let hash = counts(&dice);
            if hash.len() == 2 {
                match hash.into_values().next().unwrap() {
                    2 | 3 => dice.iter().sum(),
                    _ => 0
                }
            } else {0}
        },
        Category::FourOfAKind => {
            let hash = counts(&dice);
            if hash.len() <= 2 {
                hash.into_iter().map(|(k, v)| if v >= 4 {k * 4} else {0}).sum()
            } else {0}
        },
        Category::LittleStraight | Category::BigStraight => {
            dice.sort();
            let pattern = match category {
                Category::LittleStraight => [1, 2, 3, 4, 5],
                _ => [2, 3, 4, 5, 6]
            };
            if dice == pattern {30} else {0}
        },
        Category::Choice => dice.iter().sum(),
        Category::Yacht => {
            let hash = counts(&dice);
            if hash.len() == 1 {50} else {0}
        }
    }
}
