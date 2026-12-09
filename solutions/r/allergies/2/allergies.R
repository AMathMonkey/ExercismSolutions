all_allergies <- c(
  "eggs", "peanuts", "shellfish", "strawberries", "tomatoes",
  "chocolate", "pollen", "cats"
)

allergy <- function(num) num

allergic_to <- function(allergy_object, allergy)
  bitwAnd(allergy_object, bitwShiftL(1, match(allergy, all_allergies) - 1)) > 0

list_allergies <- function(allergy_object)
  all_allergies[bitwAnd(allergy_object, bitwShiftL(1, (1:length(all_allergies)) - 1)) > 0]
