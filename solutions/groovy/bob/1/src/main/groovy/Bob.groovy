class Bob {
    static response(input) {
        def in = input.trim()
        if (!in) return 'Fine. Be that way!'
        def q = in.endsWith('?')
        def caps = (in =~ /[A-Z]/) && (in ==~ /[^a-z]+/)
        
        if (q && caps) 'Calm down, I know what I\'m doing!'
        else if (q) 'Sure.'
        else if (caps) 'Whoa, chill out!'
        else 'Whatever.'
    }
}