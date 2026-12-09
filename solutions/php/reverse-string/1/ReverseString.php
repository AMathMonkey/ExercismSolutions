<?php

declare(strict_types=1);

function reverseString(string $text): string {
    $length = strlen($text);
    $result = '';
    for ($i = $length - 1; $i >= 0; --$i) $result .= $text[$i];
    return $result;
}
