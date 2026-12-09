object ZebraPuzzle {

  sealed trait Resident
  case object Englishman extends Resident
  case object Spaniard extends Resident
  case object Ukrainian extends Resident
  case object Norwegian extends Resident
  case object Japanese extends Resident

  case class Solution(waterDrinker: Resident, zebraOwner: Resident)

  def validate(
    colors: Option[String] = None,
    nationalities: Option[String] = None,
    pets: Option[String] = None,
    drinks: Option[String] = None,
    smokes: Option[String] = None
  ): Boolean = {
    if (colors.isDefined && !colors.get.contains("ig")) return false
    if (colors.isDefined && nationalities.isDefined && Math.abs(colors.get.indexOf('b') - nationalities.get.indexOf('n')) != 1) return false
    if (nationalities.isDefined && nationalities.get.indexOf('n') != 0) return false
    if (drinks.isDefined && drinks.get.indexOf('m') != 2) return false
    if (colors.isDefined && nationalities.isDefined && colors.get.indexOf('r') != nationalities.get.indexOf('e')) return false
    if (pets.isDefined && nationalities.isDefined && pets.get.indexOf('d') != nationalities.get.indexOf('s')) return false
    if (colors.isDefined && drinks.isDefined && colors.get.indexOf('g') != drinks.get.indexOf('c')) return false
    if (nationalities.isDefined && drinks.isDefined && nationalities.get.indexOf('u') != drinks.get.indexOf('t')) return false
    if (smokes.isDefined && pets.isDefined && smokes.get.indexOf('o') != pets.get.indexOf('s')) return false
    if (colors.isDefined && smokes.isDefined && colors.get.indexOf('y') != smokes.get.indexOf('k')) return false
    if (pets.isDefined && smokes.isDefined && Math.abs(pets.get.indexOf('f') - smokes.get.indexOf('c')) != 1) return false
    if (pets.isDefined && smokes.isDefined && Math.abs(pets.get.indexOf('h') - smokes.get.indexOf('k')) != 1) return false
    if (smokes.isDefined && drinks.isDefined && smokes.get.indexOf('l') != drinks.get.indexOf('o')) return false
    if (nationalities.isDefined && smokes.isDefined && nationalities.get.indexOf('j') != smokes.get.indexOf('p')) return false
    return true
  }

  def mapper(c: Char): Resident = c match {
    case 'n' => Norwegian
    case 'j' => Japanese
    case 'u' => Ukrainian
    case 's' => Spaniard
    case _ => Englishman
  }

  def solve: Solution = {
    for (colorsP <- "rgbyi".permutations) {
      if (validate(Some(colorsP))) {
        for (nationalitiesP <- "njuse".permutations) {
          if (validate(Some(colorsP), Some(nationalitiesP))) {
            for (petsP <- "hfsdz".permutations) {
              if (validate(Some(colorsP), Some(nationalitiesP), Some(petsP))) {
                for (drinksP <- "tmocw".permutations) {
                  if (validate(Some(colorsP), Some(nationalitiesP), Some(petsP), Some(drinksP))) {
                    for (smokesP <- "koclp".permutations) {
                      if (validate(Some(colorsP), Some(nationalitiesP), Some(petsP), Some(drinksP), Some(smokesP))) {
                        return Solution(mapper(nationalitiesP(drinksP.indexOf('w'))), mapper(nationalitiesP(petsP.indexOf('z'))))
                      } 
                    }
                  }  
                }
              }
            }
          }
        }
      }
    }
    throw new IllegalStateException("No solution found")
  }
}