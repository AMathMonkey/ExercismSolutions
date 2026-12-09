enum Allergen:
  case Eggs, Peanuts, Shellfish, Strawberries, Tomatoes, Chocolate, Pollen, Cats

object Allergies:
  def list(score: Int): List[Allergen] = 
    Allergen.values.toList.zipWithIndex.collect: 
      case (a, i) if (score & (1 << i)) > 0 => a

  def allergicTo(allergen: Allergen, score: Int): Boolean = list(score).exists(_ == allergen)
