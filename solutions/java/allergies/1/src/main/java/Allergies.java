import java.util.List;
import java.util.ArrayList;

class Allergies {
    List<Allergen> list = new ArrayList<>();
    
    Allergies(int score) {
        for (Allergen a : Allergen.values())
            if ((score & a.getScore()) > 0) list.add(a);
    }

    boolean isAllergicTo(Allergen allergen) {
        return list.contains(allergen);
    }

    List<Allergen> getList() {
        return List.copyOf(list);
    }
}
