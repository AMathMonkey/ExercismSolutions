import java.util.List;
import java.util.Map;
import java.util.HashMap;

class Knapsack {
    Map<String, Integer> cache = new HashMap<>();
    int maximumWeight;
    List<Item> items;

    int maximumValue(int maximumWeight, List<Item> items) {
        this.maximumWeight = maximumWeight;
        this.items = items;
        return recurse(0, 0);
    }

    int recurse(int weight, int pos) {
        if (pos == items.size()) return 0;
        var item = items.get(pos);
        int result = recurse(weight, pos + 1);
        if (weight + item.weight <= maximumWeight) {
            result = Math.max(result, item.value + recurse(weight + item.weight, pos + 1));
        }
        cache.put(weight + " " + pos, result);
        return result;
    }
}
