class Allergies(val score: Int) {
    private val list = Allergen.entries.filter {score and (1 shl it.ordinal) > 0}.toList()
    
    fun getList(): List<Allergen> = list
    fun isAllergicTo(allergen: Allergen) = allergen in list
}
