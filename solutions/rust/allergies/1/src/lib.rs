use strum::IntoEnumIterator;
use strum_macros::EnumIter;

pub struct Allergies {
    score: u32
}

#[derive(Debug, PartialEq, Eq, Copy, Clone, EnumIter)]
pub enum Allergen {
    Eggs,
    Peanuts,
    Shellfish,
    Strawberries,
    Tomatoes,
    Chocolate,
    Pollen,
    Cats,
}

impl Allergies {
    pub fn new(score: u32) -> Self {
        Allergies {score: score}
    }

    pub fn is_allergic_to(&self, allergen: &Allergen) -> bool {
        self.score & (1 << (*allergen as u32)) > 0 
    }

    pub fn allergies(&self) -> Vec<Allergen> {
        Allergen::iter().filter(|a| self.is_allergic_to(a)).collect()
    }
}
