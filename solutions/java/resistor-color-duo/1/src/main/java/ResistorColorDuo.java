import java.util.List;

class ResistorColorDuo {
    private static List<String> ordering = List.of(
        "black",
        "brown",
        "red",
        "orange",
        "yellow",
        "green",
        "blue",
        "violet",
        "grey",
        "white"
    );
    
    int value(String[] colors) {
        return ordering.indexOf(colors[0]) * 10 + ordering.indexOf(colors[1]);
    }
}
