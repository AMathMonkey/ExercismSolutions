<?php

declare(strict_types=1);

function aliquotSum(int $n): int {
    $n2 = (int) ($n / 2);
    $result = 0;
    for ($i = 1; $i <= $n2; ++$i) if ($n % $i == 0) $result += $i;
    return $result;
}

function getClassification(int $number): string {
    if ($number <= 0) throw new InvalidArgumentException();
    $sum = aliquotSum($number);
    return match(true) {
        $sum == $number => 'perfect',
        $sum < $number => 'deficient',
        default => 'abundant',
    };
}
