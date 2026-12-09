<?php

declare(strict_types=1);

function isValid(string $number): bool {
    $digits = 0;
    $odd = false;
    $sum = 0;
    for ($i = strlen($number) - 1; $i >= 0; --$i) {
        $c = $number[$i];
        if (!ctype_digit($c)) {
            if ($c !== ' ') return false;
            continue;
        }
        $d = (int) $c;
        if ($odd) {
            $d *= 2;
            if ($d > 9) $d -= 9;
        }
        $sum += $d;
        $odd = !$odd;
        ++$digits;
    }
    return $digits > 1 && $sum % 10 === 0;
}
