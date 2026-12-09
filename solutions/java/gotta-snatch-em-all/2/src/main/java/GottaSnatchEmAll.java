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
        if (collections.isEmpty()) return newCollection(List.of());
        var result = new HashSet<>(collections.get(0));
        collections.stream().skip(1).forEach(result::retainAll);
        return result;
    }

    static Set<String> allCards(List<Set<String>> collections) {
        var result = newCollection(List.of());
        collections.stream().forEach(result::addAll);
        return result;
    }
}
