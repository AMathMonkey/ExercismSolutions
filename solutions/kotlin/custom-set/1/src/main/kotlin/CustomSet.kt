class CustomSet(vararg es: Int) {

    val elems = es.map {it to true}.toMap().toMutableMap()

    fun isEmpty(): Boolean = elems.isEmpty()

    fun isSubset(other: CustomSet): Boolean =
        elems.keys.all {it in other.elems}

    fun isDisjoint(other: CustomSet): Boolean =
        elems.keys.all {it !in other.elems}

    fun contains(e: Int): Boolean = e in elems

    fun intersection(other: CustomSet): CustomSet = CustomSet().also {
        for (e in elems.keys) if (e in other.elems) it.add(e)
    }

    fun add(e: Int) { elems[e] = true }

    override fun equals(other: Any?): Boolean = elems == (other as? CustomSet)?.elems

    override fun toString(): String = elems.toString()

    operator fun plus(other: CustomSet): CustomSet = CustomSet().also {
        for (e in elems.keys) it.add(e)
        for (e in other.elems.keys) it.add(e)
    }

    operator fun minus(other: CustomSet): CustomSet = CustomSet().also {
        for (e in elems.keys) if (e !in other.elems) it.add(e)
    }
}
