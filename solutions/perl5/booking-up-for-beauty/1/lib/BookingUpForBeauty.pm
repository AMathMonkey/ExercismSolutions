package BookingUpForBeauty;

use v5.40;

use DateTime::Tiny;

use Exporter qw(import);
our @EXPORT_OK = qw(appointment_has_passed is_afternoon_appointment describe_appointment);

# Private subroutines conventionally start with an underscore.
# It isn't necessary, but provided for convenience.
sub _parse_datetime ($date_string) {
    return DateTime::Tiny->from_string($date_string)
}

sub appointment_has_passed ($date_string) {
    my $time = _parse_datetime($date_string);
    return DateTime::Tiny->now->ymdhms gt $time->ymdhms;
}

sub is_afternoon_appointment ($date_string) {
    my $hour = _parse_datetime($date_string)->hour;
    return $hour >= 12 && $hour < 18;
}

sub describe_appointment ($date_string) {
    my $time = _parse_datetime($date_string);
    my $hour = $time->hour;
    my $amPm = $hour >= 12 ? 'PM' : 'AM';
    $hour %= 12;
    $hour = 12 if $hour == 0;
    return sprintf('You have an appointment on %02d/%02d/%04d %d:%02d %s', 
        $time->month,
        $time->day,
        $time->year,
        $hour,
        $time->minute,
        $amPm,
    );
}

1;
