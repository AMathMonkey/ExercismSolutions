import java.util.ArrayList;
import java.util.List;
import java.util.Map;

class ProteinTranslator {

    private static Map<String, String> MAPPINGS = Map.ofEntries(
        Map.entry("AUG", "Methionine"),
        Map.entry("UUU", "Phenylalanine"),
        Map.entry("UUC", "Phenylalanine"),
        Map.entry("UUA", "Leucine"),
        Map.entry("UUG", "Leucine"),
        Map.entry("UCU", "Serine"),
        Map.entry("UCC", "Serine"),
        Map.entry("UCA", "Serine"),
        Map.entry("UCG", "Serine"),
        Map.entry("UAU", "Tyrosine"),
        Map.entry("UAC", "Tyrosine"),
        Map.entry("UGU", "Cysteine"),
        Map.entry("UGC", "Cysteine"),
        Map.entry("UGG", "Tryptophan"),
        Map.entry("UAA", "STOP"),
        Map.entry("UAG", "STOP"),
        Map.entry("UGA", "STOP")
    );

    List<String> translate(String rnaSequence) {
        var result = new ArrayList<String>();
        for (int i = 0, len = rnaSequence.length(); i < len; i += 3) {
            try {
                String mapping = MAPPINGS.get(rnaSequence.substring(i, i + 3));
                if (mapping.equals("STOP")) return result;
                result.add(mapping);
            } catch (IndexOutOfBoundsException | NullPointerException e) {
                throw new IllegalArgumentException("Invalid codon", e);
            }
        }
        return result;
    }
}
