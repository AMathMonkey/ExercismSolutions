<?php

declare(strict_types=1);

function detectAnagrams(string $word, array $anagrams): array {
    $norm = strtolower($word);
    $sorted = str_split($norm);
    sort($sorted);
    $res = [];
    foreach ($anagrams as $word) {
        $normWord = strtolower($word);
        if ($normWord == $norm) continue;
        $sortedWord = str_split($normWord);
        sort($sortedWord);
        if ($sortedWord == $sorted) $res[] = $word;
    }
    return $res;
}
