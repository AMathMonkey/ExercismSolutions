class Darts {
    int score(double xOfDart, double yOfDart) {
        double dist = Math.hypot(xOfDart, yOfDart);
        return dist > 10 ? 0 :
            dist > 5 ? 1 :
            dist > 1 ? 5 :
            10;
    }
}
