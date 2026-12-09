import java.lang.StringBuilder;

class ReverseString {
    String reverse(String inputString) {
        var result = new StringBuilder();
        for (int i = inputString.length() - 1; i >= 0; --i) {
            result.append(inputString.charAt(i));
        }
        return result.toString();
    }  
}
