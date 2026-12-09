import java.util.List;
import java.util.Set;
import java.util.HashSet;

class GottaSnatchEmAll {

    static Set<String> newCollection(List<String> cards) {
        return new HashSet<>(Set.copyOf(cards));
    }

    static boolean addCard(String card, Set<String> collection) {
        return collection.add(card);
    }

    static boolean canTrade(Set<String> myCollection, Set<String> theirCollection) {
        return myCollection.stream().anyMatch(s -> !theirCollection.contains(s))
            && theirCollection.stream().anyMatch(s -> !myCollection.contains(s));
    }

    static Set<String> commonCards(List<Set<String>> collections) {
        var result = newCollection(List.of());
        if (collections.isEmpty()) return result;
        for (String s : collections.get(0)) 
            if (collections.stream().skip(1).allMatch(c -> c.contains(s)))
                addCard(s, result);
        return result;
    }

    static Set<String> allCards(List<Set<String>> collections) {
        var result = newCollection(List.of());
        for (Set<String> c : collections)
            c.stream().forEach(s -> addCard(s, result));
        return result;
    }
}
