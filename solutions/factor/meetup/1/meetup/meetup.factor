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
      "Sunday" => [ dup sunday? [ sunday> ] unless ]
      "Monday" => [ dup monday? [ monday> ] unless ]
      "Tuesday" => [ dup tuesday? [ tuesday> ] unless ]
      "Wednesday" => [ dup wednesday? [ wednesday> ] unless ]
      "Thursday" => [ dup thursday? [ thursday> ] unless ]
      "Friday" => [ dup friday? [ friday> ] unless ]
      "Saturday" => [ dup saturday? [ saturday> ] unless ]
    } case ;
