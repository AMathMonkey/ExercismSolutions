public class Hamming {
    private int hammingDistance = 0;
    
    public Hamming(String leftStrand, String rightStrand) {
        int length = leftStrand.length();
        if (length != rightStrand.length()) 
            throw new IllegalArgumentException("strands must be of equal length");
        for (int i = 0; i < length; ++i) 
            if (leftStrand.charAt(i) != rightStrand.charAt(i)) ++hammingDistance;
    }

    public int getHammingDistance() {
        return hammingDistance;
    }
}
