import java.util.Map;
import java.util.LinkedHashMap;

class RaindropConverter {

    private static final Map<Integer, String> MAPPINGS = new LinkedHashMap<>();
    static {
        MAPPINGS.put(3, "Pling");
        MAPPINGS.put(5, "Plang");
        MAPPINGS.put(7, "Plong");
    }

    String convert(int number) {
        var result = new StringBuilder();
        for (var e : MAPPINGS.entrySet()) {
            if (number % e.getKey() == 0) result.append(e.getValue());
        }
        if (result.length() == 0) result.append(number);
        return result.toString();
    }

}
