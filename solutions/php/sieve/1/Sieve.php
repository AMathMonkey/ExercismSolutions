<?php

declare(strict_types=1);

function sieve(int $limit): array {
    $marks = [];
    for ($i = 2; $i <= $limit; ++$i) {
        if ($marks[$i]) continue;
        for ($j = $i * 2; $j <= $limit; $j += $i)
            $marks[$j] = true;
    }
    $res = [];
    for ($i = 2; $i <= $limit; ++$i)
        if (!$marks[$i]) $res[] = $i;
    return $res;
}
