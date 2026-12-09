import java.util.*;

class School {

    Set<String> students = new HashSet<>();
    Map<Integer, Set<String>> roster = new TreeMap<>();

    boolean add(String student, int grade) {
        if (!students.add(student)) return false;
        roster.computeIfAbsent(grade, _k -> new TreeSet<>()).add(student);
        return true;
    }

    List<String> roster() {
        return roster.values().stream().flatMap(Collection::stream).toList();
    }

    List<String> grade(int grade) {
        Set<String> g = roster.get(grade);
        return g == null ? Collections.emptyList() : g.stream().toList();
    }

}
