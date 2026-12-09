-module(meetup).
-export([meetup/4]).

meetup(Year, Month, DayOfWeekAtom, Week) ->
    AnchorDay = get_anchor_day(Week, Year, Month),
    AnchorDayOfWeek = calendar:day_of_the_week(Year, Month, AnchorDay) - 1,
    DayOfWeek = day_to_int(DayOfWeekAtom),
    {Year, Month, AnchorDay - mod(AnchorDayOfWeek - DayOfWeek, 7)}.

get_anchor_day(first, _, _) -> 7;
get_anchor_day(second, _, _) -> 14;
get_anchor_day(third, _, _) -> 21;
get_anchor_day(fourth, _, _) -> 28;
get_anchor_day(teenth, _, _) -> 19;
get_anchor_day(last, Year, Month) -> calendar:last_day_of_the_month(Year, Month).

day_to_int(monday) -> 0;
day_to_int(tuesday) -> 1;
day_to_int(wednesday) -> 2;
day_to_int(thursday) -> 3;
day_to_int(friday) -> 4;
day_to_int(saturday) -> 5;
day_to_int(sunday) -> 6.

mod(A, B) when A >= 0 -> A rem B;
mod(A, B) -> (A + B) rem B.
