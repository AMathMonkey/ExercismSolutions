<?php

declare(strict_types=1);

function distance(string $strandA, string $strandB): int {
    $len = strlen($strandA);
    if ($len != strlen($strandB)) throw new InvalidArgumentException('strands must be of equal length');
    $result = 0;
    for ($i = 0; $i < $len; ++$i) if ($strandA[$i] !== $strandB[$i]) ++$result;
    return $result;
}
