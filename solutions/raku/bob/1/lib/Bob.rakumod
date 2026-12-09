#`[
    Declare role 'Bob' and unit-scope the role
    i.e. everything in this file is part of 'Bob'.
]
unit role Bob;

method hey () {
    my $phrase = self.trim;
    return 'Fine. Be that way!' unless $phrase;
    my $question = $phrase.ends-with: '?';
    my $all-caps = $phrase.uc eq $phrase && $phrase ~~ /<[A .. Z]>/;
    if $question && $all-caps { 'Calm down, I know what I\'m doing!' }
    elsif $question { 'Sure.' }
    elsif $all-caps { 'Whoa, chill out!' }
    else { 'Whatever.' }
}
