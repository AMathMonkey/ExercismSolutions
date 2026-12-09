unit class Clock;

has $!hour is built = 0;
has $!minute is built;

constant MINUTES_IN_DAY = 24 * 60;

method time {
    "%02d:%02d".sprintf($!minute div 60, $!minute mod 60);
}

method add (:$minutes --> Clock) {
    Clock.new(minute => $!minute + $minutes);
}

method subtract (:$minutes --> Clock) {
    $.add(minutes => -$minutes);
}

submethod TWEAK {
    $!minute = ($!minute + $!hour * 60) mod MINUTES_IN_DAY;
    $!hour = 0;
}
