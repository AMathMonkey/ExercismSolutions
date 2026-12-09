<?php

declare(strict_types=1);

function detectAnagrams(string $word, array $anagrams): array {
    $norm = strtolower($word);
    $sorted = str_split($norm);
    sort($sorted);
    return array_filter($anagrams, function ($word) use ($norm, $sorted) {
        $normWord = strtolower($word);
        if ($normWord == $norm) return false;
        $sortedWord = str_split($normWord);
        sort($sortedWord);
        return $sortedWord == $sorted;
    });
}
