import java.util.List;
import java.util.Random;

class DnDCharacter {

    private static Random RAND = new Random();

    private int strength;
    private int dexterity;
    private int constitution;
    private int intelligence;
    private int wisdom;
    private int charisma;
    private int hitpoints;

    public DnDCharacter() {
        strength = ability(rollDice());
        dexterity = ability(rollDice());
        constitution = ability(rollDice());
        intelligence = ability(rollDice());
        wisdom = ability(rollDice());
        charisma = ability(rollDice());
        hitpoints = 10 + modifier(constitution);
    }

    int ability(List<Integer> scores) {
        int sum = scores.stream().mapToInt(Integer::intValue).sum();
        return sum - scores.stream().mapToInt(Integer::intValue).min().orElseThrow();
    }

    List<Integer> rollDice() {
        return RAND.ints(1, 7).limit(4).mapToObj(Integer::valueOf).toList();
    }

    int modifier(int input) {
        return (int) Math.floor((input - 10) / 2.0);
    }

    int getStrength() {
        return strength;
    }

    int getDexterity() {
        return dexterity;
    }

    int getConstitution() {
        return constitution;
    }

    int getIntelligence() {
        return intelligence;
    }

    int getWisdom() {
        return wisdom;
    }

    int getCharisma() {
        return charisma;
    }

    int getHitpoints() {
        return hitpoints;
    }
}
