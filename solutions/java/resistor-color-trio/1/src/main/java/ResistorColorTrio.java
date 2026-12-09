import java.util.List;

class ResistorColorTrio {
    private List<String> COLORS = List.of(
        "black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white");
    
    String label(String[] colors) {
        String result = COLORS.indexOf(colors[0]) * 10 + COLORS.indexOf(colors[1]) +
            "0".repeat(COLORS.indexOf(colors[2]));
        if (result.endsWith("000000000")) return result.substring(0, result.length() - 9) + " gigaohms";
        if (result.endsWith("000000")) return result.substring(0, result.length() - 6) + " megaohms";
        if (result.endsWith("000")) return result.substring(0, result.length() - 3) + " kiloohms";
        return result + " ohms";
    }
}
