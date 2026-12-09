import java.util.List;
import java.util.stream.Stream;

class Flattener {

    <T> List<T> flatten(List<T> list) {
        return list.stream().flatMap(item -> {
            if (item == null) return Stream.empty();
            if (item instanceof List l) return flatten(l).stream();
            return Stream.of(item);
        }).toList();
    }

}