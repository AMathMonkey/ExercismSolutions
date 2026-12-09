class RemoteControlCar {
    private int battery = 100;
    private int distance = 0;
    
    public static RemoteControlCar Buy() => new RemoteControlCar();

    public string DistanceDisplay() => $"Driven {distance} meters";

    public string BatteryDisplay() => battery == 0 ? "Battery empty" : $"Battery at {battery}%";

    public void Drive() {
        if (battery == 0) return;
        distance += 20;
        battery -= 1;
    }
}
