class Lasagna
{
    public int ExpectedMinutesInOven() => 40;

    public int RemainingMinutesInOven(int timeSoFar) => ExpectedMinutesInOven() - timeSoFar;

    public int PreparationTimeInMinutes(int layers) => layers * 2;

    public int ElapsedTimeInMinutes(int layers, int timeSoFar) => PreparationTimeInMinutes(layers) + timeSoFar;
}
