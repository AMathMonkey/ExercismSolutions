object ResistorColorDuo {

    fun value(vararg colors: Color): Int =
        if (colors.size == 1) colors[0].ordinal
        else colors[0].ordinal * 10 + colors[1].ordinal
    
}
