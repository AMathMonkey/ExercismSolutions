oo::class create Clock {

    constructor {hour minute} {
        my variable minutes
        set minutes [expr {($hour * 60 + $minute) % (24 * 60)}]
    }

    method toString {} {
        my variable minutes
        format {%02d:%02d} [expr {int($minutes / 60)}] [expr {$minutes % 60}]
    }

    method add {otherMinutes} {
        my variable minutes
        Clock new 0 [expr {$minutes + $otherMinutes}]
    }

    method subtract {minutes} {
        my add [expr {-$minutes}]
    }

    method == {other} {
        expr {[my toString] eq [$other toString]}
    }

    forward equals my ==

    export ==
}
