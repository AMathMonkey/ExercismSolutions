USING: kernel pair-rocket calendar calendar.format calendar.parser accessors assocs sequences ;
IN: split-second-stopwatch

SYMBOLS: +ready+ +running+ +stopped+ ;

TUPLE: stopwatch state elapsed laps ;

: <stopwatch> ( -- stopwatch )
    +ready+ duration new { } stopwatch boa ;

: state ( stopwatch -- string )
    state>> IH{ 
        +ready+ => "ready" 
        +running+ => "running" 
        +stopped+ => "stopped"
    } at ;

: current-lap ( stopwatch -- string )
    elapsed>> duration>hms ;

: total ( stopwatch -- string )
    [ laps>> ] [ elapsed>> ] bi [ duration+ ] reduce duration>hms ;

: previous-laps ( stopwatch -- arr )
    laps>> [ duration>hms ] map ;

: advance-time ( str stopwatch -- )
    dup state>> +running+ eq? [
        [ swap hms>duration duration+ ] with change-elapsed drop
    ] [ 2drop ] if ;

: start ( stopwatch -- )
    dup state>> +running+ [ eq? [ "Can't start when running" throw ] when ] keep
    swap state<< ;

: stop ( stopwatch -- )
    dup state>> +running+ eq? [ "Can't stop when not running" throw ] unless
    +stopped+ swap state<< ;

: reset ( stopwatch -- )
    dup state>> +stopped+ eq? [ "Can't reset when not stopped" throw ] unless
    +ready+ >>state duration new >>elapsed { } swap laps<< ;

: lap ( stopwatch -- )
    dup state>> +running+ eq? [ "Can't lap when not running" throw ] unless
    [ elapsed>> ] keep [ swap suffix ] with change-laps 
    duration new swap elapsed<< ;
