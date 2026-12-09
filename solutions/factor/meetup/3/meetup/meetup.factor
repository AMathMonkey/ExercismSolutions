USING: kernel math combinators calendar calendar.english calendar.private ranges sequences pair-rocket ;
IN: meetup

:: meetup ( year month week dayofweek -- timestamp )
    year month week {
        "first" => [ 1 ]
        "second" => [ 8 ]
        "third" => [ 15 ]
        "fourth" => [ 22 ]
        "last" => [ year month 1 <date> days-in-month 6 - ]
        "teenth" => [ 13 ]
    } case <date>
    dayofweek day-names index [ day-this-week ] curry day>= ;
