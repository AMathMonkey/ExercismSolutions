-module(meetup).

-import(calendar, [day_of_the_week/3, last_day_of_the_month/2]).
-export([meetup/4]).

meetup(Year, Month, DayOfWeekAtom, Week) ->
    AnchorDay = day_to_check(Week, Year, Month),
    AnchorDayOfWeek = day_of_the_week(Year, Month, AnchorDay) - 1,
    DayOfWeek = day_to_int(DayOfWeekAtom),
    {Year, Month, AnchorDay - mod(AnchorDayOfWeek - DayOfWeek, 7)}.

day_to_check(Week, Year, Month) ->
    case Week of
        first -> 7;
        second -> 14;
        third -> 21;
        fourth -> 28;
        teenth -> 19;
        last -> last_day_of_the_month(Year, Month)
    end.

day_to_int(monday) -> 0;
day_to_int(tuesday) -> 1;
day_to_int(wednesday) -> 2;
day_to_int(thursday) -> 3;
day_to_int(friday) -> 4;
day_to_int(saturday) -> 5;
day_to_int(sunday) -> 6.

mod(A, B) when A >= 0 -> A rem B;
mod(A, B) -> (A+B) rem B.
