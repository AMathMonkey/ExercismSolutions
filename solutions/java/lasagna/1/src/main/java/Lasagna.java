public class Lasagna {
    public int expectedMinutesInOven() {
        return 40;
    }

    public int remainingMinutesInOven(int timeSoFar) {
        return expectedMinutesInOven() - timeSoFar;
    }

    public int preparationTimeInMinutes(int layers) {
        return layers * 2;
    }

    public int totalTimeInMinutes(int layers, int timeSoFar) {
        return preparationTimeInMinutes(layers) + timeSoFar;
    }
}
