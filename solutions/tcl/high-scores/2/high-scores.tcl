#! tclsh

oo::class create HighScores {
    constructor {} {
        my variable scores
        set scores [list]
    }
    
    method addScores {args} {
        my variable scores
        set scores [concat $scores $args]
    }

    method scores {} {
        my variable scores
        return $scores
    }

    method latest {} {
        my variable scores
        lindex $scores end
    }
    
    method personalBest {} {
        my variable scores
        expr {[llength $scores] > 0 ? [::tcl::mathfunc::max {*}$scores] : {}}
    }

    method topThree {} {
        my variable scores
        set sorted [lsort -integer -decreasing $scores]
        expr {[llength $sorted] <= 3 ? $sorted : [lrange $sorted 0 2]}
    }
}
