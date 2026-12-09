<?php

declare(strict_types=1);

function transform(array $input): array {
    $res = [];
    foreach ($input as $scoreStr => $letters) {
        $score = (int) $scoreStr;
        foreach ($letters as $letter) $res[strtolower($letter)] = $score;
    }
    return $res;
}
