real((R, _), R).
imaginary((_, I), I).

conjugate((R, I), Conjugate) :-
    NegI is -I,
    Conjugate = (R, NegI).
abs((R, I), Abs) :- Abs is sqrt(R ^ 2 + I ^ 2).

add((R1, I1), (R2, I2), CAdd) :-
    R is R1 + R2,
    I is I1 + I2,
    CAdd = (R, I).
sub(C1, (R2, I2), CSub) :-
    NegR2 is -R2,
    NegI2 is -I2,
    add(C1, (NegR2, NegI2), CSub).

mul((R1, I1), (R2, I2), CMul) :- 
    R is R1 * R2 - I1 * I2,
    I is I1 * R2 + R1 * I2,
    CMul = (R, I).
div((R1, I1), (R2, I2), CDiv) :-
    Divisor is R2 ^ 2 + I2 ^ 2,
    R is (R1 * R2 + I1 * I2) / Divisor,
    I is (I1 * R2 - R1 * I2) / Divisor,
    CDiv = (R, I).
