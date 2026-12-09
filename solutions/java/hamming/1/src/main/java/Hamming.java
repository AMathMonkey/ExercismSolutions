public class Hamming {
    private final String left;
    private final String right;
    private final int length;
    
    public Hamming(String leftStrand, String rightStrand) {
        left = leftStrand;
        right = rightStrand;
        length = left.length();
        if (length != right.length()) throw new IllegalArgumentException("strands must be of equal length");
    }

    public int getHammingDistance() {
        int result = 0;
        for (int i = 0; i < length; ++i) if (left.charAt(i) != right.charAt(i)) ++result;
        return result;
    }
}
