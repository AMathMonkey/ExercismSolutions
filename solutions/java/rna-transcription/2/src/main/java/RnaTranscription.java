import java.util.stream.Collectors;

class RnaTranscription {

    String transcribe(String dnaStrand) {
        return dnaStrand.chars().mapToObj(c -> switch (c) {
            case 'G' -> "C";
            case 'C' -> "G";
            case 'T' -> "A";
            case 'A' -> "U";
            default -> throw new IllegalArgumentException("Invalid nucleotide");
        }).collect(Collectors.joining());
    }

}
