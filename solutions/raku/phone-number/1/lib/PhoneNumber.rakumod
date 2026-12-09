unit module PhoneNumber;

constant @errors = (
   '11 digits must start with 1',
   'must not be greater than 11 digits',
   'must not be fewer than 10 digits',
   'letters not permitted',
   'punctuations not permitted',
   'area code cannot start with zero',
   'area code cannot start with one',
   'exchange code cannot start with zero',
   'exchange code cannot start with one',
);

sub clean-number ($number) is export {
    die @errors[3] if $number ~~ / <:L> /;
    die @errors[4] unless $number ~~ /^ <[ \d + \h ( ) . - ]>+ $/;
    my $digits = ($number ~~ m:g/ \d /).join;
    die @errors[1] if $digits.chars > 11;
    die @errors[2] if $digits.chars < 10;
    if $digits.chars == 11 {
        die @errors[0] unless $digits.substr-eq('1', 0);
        $digits .= substr(1);
    }
    die @errors[5] if $digits.substr-eq('0', 0);
    die @errors[6] if $digits.substr-eq('1', 0);
    die @errors[7] if $digits.substr-eq('0', 3);
    die @errors[8] if $digits.substr-eq('1', 3);
    $digits;
}
