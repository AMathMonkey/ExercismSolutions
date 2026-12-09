class RotationalCipher {
    private int key

    RotationalCipher(int key) {
        this.key = key
    }

    String rotate(String cipherText) {
        cipherText.collect {
            def c = it as char
            if (c.letter) {
                def base = (c.upperCase ? 'A' : 'a') as char
                ((c - base + key) % 26 + base) as char
            } else c 
        }.join()
    }
}
