using System.Text;

public static class Identifier {
    public static string Clean(string identifier) {
        StringBuilder result = new();
        bool upperNext = false;
        foreach (char c in identifier) {
            if (c == ' ') result.Append('_');
            else if (char.IsControl(c)) result.Append("CTRL");
            else if (c == '-') {
                upperNext = true;
                continue;
            } else if (char.IsLetter(c) && !char.IsBetween(c, 'α', 'ω')) {
                result.Append(upperNext ? char.ToUpper(c) : c);
            }
            upperNext = false;
        }
        return result.ToString();
    }
}
