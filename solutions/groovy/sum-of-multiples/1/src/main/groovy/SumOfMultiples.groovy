class SumOfMultiples {

    static int sum(List<Integer> factors, int limit) {
        Set nums = [0]
        factors.each {
            def range = (it ..< limit).by(it)
            if (it > 0 && !range.reverse) range.each(nums.&add)
        }
        nums.sum()
    }
}