<?php

declare(strict_types=1);

class Allergies {
    public function __construct(int $score) {
        $this->score = $score;
    }

    public function isAllergicTo(Allergen $allergen): bool {
        return (bool) ($this->score & $allergen->getScore());
    }

    public function getList(): array {
        return array_filter(Allergen::allergenList(), fn($a) => $this->isAllergicTo($a));
    }
}

class Allergen {
    const EGGS = 1 << 0;
    const PEANUTS = 1 << 1;
    const SHELLFISH = 1 << 2;
    const STRAWBERRIES = 1 << 3;
    const TOMATOES = 1 << 4;
    const CHOCOLATE = 1 << 5;
    const POLLEN = 1 << 6;
    const CATS = 1 << 7;

    public function __construct(int $score) {
        $this->score = $score;
    }

    public function getScore() {
        return $this->score;
    }
    
    public static function allergenList(): array {
        return array_map(fn($i) => new Allergen($i), [
            self::EGGS,
            self::PEANUTS,
            self::SHELLFISH,
            self::STRAWBERRIES,
            self::TOMATOES,
            self::CHOCOLATE,
            self::POLLEN,
            self::CATS
        ]);
    }
}
