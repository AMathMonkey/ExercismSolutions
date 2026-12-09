class ArmstrongNumbers {

    boolean isArmstrongNumber(int numberToCheck) {
        var s = String.valueOf(numberToCheck);
        int digits = s.length();
        int sum = 0;
        for (char c : s.toCharArray()) sum += (int) Math.pow(Character.getNumericValue(c), digits);
        return sum == numberToCheck;
    }

}
