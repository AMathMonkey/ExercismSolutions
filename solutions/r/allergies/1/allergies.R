all_allergies <- c(
  "eggs", "peanuts", "shellfish", "strawberries", "tomatoes",
  "chocolate", "pollen", "cats"
)

allergy <- function(num) num

allergic_to <- function(allergy_object, allergy) {
  pos <- match(allergy, all_allergies) - 1
  bitwAnd(allergy_object, bitwShiftL(1, pos)) > 0
}

list_allergies <- function(allergy_object) {
  all_allergies[Vectorize(allergic_to)(allergy_object, all_allergies)]
}
