import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

class HandshakeCalculator {

    List<Signal> calculateHandshake(int number) {
        var values = Signal.values();
        var result = IntStream.range(0, 4).mapToObj(Integer::valueOf)
            .filter(i -> (number & (1 << i)) > 0)
            .map(i -> values[i])
            .collect(Collectors.toCollection(ArrayList::new));
        if ((number & (1 << 4)) > 0) Collections.reverse(result);
        return result;
    }

}
