import java.math.BigInteger;

class Grains {

    BigInteger grainsOnSquare(final int square) {
        if (square < 1 || square > 64) throw new IllegalArgumentException("square must be between 1 and 64");
        return BigInteger.valueOf(2).pow(square - 1);
    }

    BigInteger grainsOnBoard() {
        var result = BigInteger.valueOf(0);
        for (int i = 1; i <= 64; ++i) {
            result = result.add(grainsOnSquare(i));
        }
        return result;
    }

}
