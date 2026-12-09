<?php

declare(strict_types=1);

function format(string $name, int $number): string
{
    $nMod100 = $number % 100;
    $nMod10 = $number % 10;
    if ($nMod100 >= 11 && $nMod100 <= 13) $suffix = 'th';
    else if ($nMod10 == 1) $suffix = 'st';
    else if ($nMod10 == 2) $suffix = 'nd';
    else if ($nMod10 == 3) $suffix = 'rd';
    else $suffix = 'th';
    return "$name, you are the $number$suffix customer we serve today. Thank you!";
}
