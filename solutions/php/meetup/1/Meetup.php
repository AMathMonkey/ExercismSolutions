<?php

declare(strict_types=1);

function meetup_day(int $year, int $month, string $which, string $weekday): DateTimeImmutable {
    $anchorDay = get_anchor_day($which, $year, $month);
    $anchorDayOfWeek = (int) (new DateTimeImmutable("$year-$month-$anchorDay"))->format('w');
    $resultDate = $anchorDay - mod($anchorDayOfWeek - weekday_to_int($weekday), 7);
    return new DateTimeImmutable("$year-$month-$resultDate");
}

function mod(int $A, int $B): int {
    return ($A >= 0) ? $A % $B : ($A + $B) % $B;
}

function get_anchor_day(string $which, int $year, int $month): int {
    return match ($which) {
        'first' => 7,  
        'second' => 14,  
        'third' => 21,  
        'fourth' => 28,  
        'teenth' => 19,  
        'last' => (int) (new DateTimeImmutable("$year-$month-01"))->format('t'),  
    }; 
}

function weekday_to_int(string $weekday): int {
    return match ($weekday) {
        'Sunday' => 0,
        'Monday' => 1,
        'Tuesday' => 2,
        'Wednesday' => 3,
        'Thursday' => 4,
        'Friday' => 5,
        'Saturday' => 6,
    };
}
