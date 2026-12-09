<?php
declare(strict_types=1);

class ResistorColorDuo {
    public function getColorsValue(array $colors): int {
        static $order;
        $order ??= explode(' ', 'black brown red orange yellow green blue violet grey white');
        return 10 * array_search($colors[0], $order) + array_search($colors[1], $order);
    }
}
