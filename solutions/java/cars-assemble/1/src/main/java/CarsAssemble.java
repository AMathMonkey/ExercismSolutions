public class CarsAssemble {

    public double productionRatePerHour(int speed) {
        double factor = speed >= 10 ? 0.77 :
            speed >= 9 ? 0.8 :
            speed >= 5 ? 0.9 :
            1;
        return factor * speed * 221;
    }

    public int workingItemsPerMinute(int speed) {
        return (int) productionRatePerHour(speed) / 60;
    }
}
