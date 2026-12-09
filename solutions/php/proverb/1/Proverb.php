<?php

declare(strict_types=1);

class Proverb {
    public function recite($strings) {
        $result = [];
        for ($i = 0; $i + 1 < count($strings); ++$i)
            $result[] = 'For want of a ' . $strings[$i] . ' the ' . $strings[$i + 1] . ' was lost.';
        if ($strings) $result[] = 'And all for the want of a ' . $strings[0] . '.';
        return $result;
    }
}
