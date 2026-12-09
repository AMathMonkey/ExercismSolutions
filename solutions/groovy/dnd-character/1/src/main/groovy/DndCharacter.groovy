class DndCharacter {
    int strength
    int dexterity
    int constitution
    int intelligence
    int wisdom
    int charisma
    int hitpoints

    private static def rInts = new Random().ints(1, 7).iterator()

    int ability() {
        rInts.take(4).toList().sort().drop(1).sum()
    }

    DndCharacter() {
        strength = ability()
        dexterity = ability()
        constitution = ability()
        intelligence = ability()
        wisdom = ability()
        charisma = ability()
        hitpoints = 10 + modifier(constitution)
    }

    int modifier(int v) {
        Math.floor((v - 10) / 2) as int
    }
}
