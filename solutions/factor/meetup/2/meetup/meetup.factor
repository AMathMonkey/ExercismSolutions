USING: kernel math combinators calendar ranges sequences pair-rocket ;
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
    dayofweek {
      "Sunday" => [ sunday>= ]
      "Monday" => [ monday>= ]
      "Tuesday" => [ tuesday>= ]
      "Wednesday" => [ wednesday>= ]
      "Thursday" => [ thursday>= ]
      "Friday" => [ friday>= ]
      "Saturday" => [ saturday>= ]
    } case ;
