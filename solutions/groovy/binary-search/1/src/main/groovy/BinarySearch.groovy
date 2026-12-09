 @groovy.transform.TupleConstructor
class BinarySearch {

    List data

    int indexOf(item) {
        int left = 0
        int right = data.size() - 1
        while (left <= right) {
            int middle = left + (right - left).intdiv(2)
            switch (data[middle]) {
                case item: return middle
                case {it < item}: left = middle + 1; break
                default: right = middle - 1
            }
        }
        -1
    }

}
