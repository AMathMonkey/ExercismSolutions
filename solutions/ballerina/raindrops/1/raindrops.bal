final [int, string][] MAPPINGS = [
    [3, "Pling"],
    [5, "Plang"],
    [7, "Plong"]
];

public function convert(int n) returns string {
    string result = "";
    foreach var [n1, s] in MAPPINGS {
        if n % n1 == 0 {
            result += s;
        }
    }
    return result.length() > 0 ? result : n.toString(); 
}
