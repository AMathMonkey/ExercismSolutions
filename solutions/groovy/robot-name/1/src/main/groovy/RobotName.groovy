class RobotName {

    static final Set usedNames = []
    static final rand = new SplittableRandom()
    static final letterGen = rand.ints(0, 26).iterator()
    static final numberGen = rand.ints(0, 10).iterator()
    static final letters = 'A'..'Z'
    
    String name

    String newNameGen() {
        def recur
        recur = {
            def newName = new StringBuilder()
            2.times {newName.append(letters[letterGen.next()])}
            3.times {newName.append(numberGen.next())}
            newName = newName.toString()
            if (newName in usedNames) {
                recur.trampoline()
            } else {
                usedNames.add(newName)
                newName
            }
        }.trampoline()
        recur()
    }

    RobotName() {
        name = newNameGen()
    }

    void reset() {
        def oldName = name
        name = newNameGen()
        usedNames.remove(oldName)
    }

}
