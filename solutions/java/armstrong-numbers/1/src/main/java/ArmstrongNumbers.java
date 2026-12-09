class ArmstrongNumbers {

    boolean isArmstrongNumber(int numberToCheck) {
        var s = Integer.toString(numberToCheck);
        int digits = s.length();
        int sum = 0;
        for (char c : s.toCharArray()) sum += (int) Math.pow(Character.digit(c, 10), digits);
        return sum == numberToCheck;
    }

}
