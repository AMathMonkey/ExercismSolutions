unit class Clock;

has $!hour is built = 0;
has $!minute is built;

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
    $!minute = ($!minute + $!hour * 60) mod (24 * 60);
    $!hour = 0;
}
