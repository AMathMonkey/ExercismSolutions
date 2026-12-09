class RnaTranscription {

    String transcribe(String dnaStrand) {
        var result = new char[dnaStrand.length()];
        for (int i = 0; i < result.length; ++i) {
            result[i] = switch (dnaStrand.charAt(i)) {
                case 'G' -> 'C';
                case 'C' -> 'G';
                case 'T' -> 'A';
                case 'A' -> 'U';
                default -> throw new IllegalArgumentException("Invalid nucleotide");
            };
        }
        return new String(result);
    }

}
