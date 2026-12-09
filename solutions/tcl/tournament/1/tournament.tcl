set formatString "%-30s | %2s | %2s | %2s | %2s | %2s\n"

proc tournamentResults {filename} {
    set teams [statsDict $filename]
    set order [lsort -command [list compare $teams] [dict keys $teams]]
    set result [format $::formatString Team MP W D L P]
    foreach team $order {
        set teamDict [dict get $teams $team]
        dict with teamDict {
            append result [format $::formatString $team $matches $wins $draws $losses $points]
        }
    }
    string range $result 0 end-1
}

proc compare {teams a b} {
    set aPoints [dict get $teams $a points]
    set bPoints [dict get $teams $b points]
    expr {$aPoints != $bPoints ? $bPoints - $aPoints : [string compare $a $b]}
}

proc newTeam {} {
    dict create wins 0 losses 0 draws 0 matches 0 points 0
}

proc statsDict {filename} {
    set input [open $filename]
    set teams [dict create]
    while {[gets $input line] >= 0} {
        if {[string is space $line]} {continue}
        lassign [split $line {;}] teamName otherName result
        set team [expr {[dict exists $teams $teamName] ? [dict get $teams $teamName] : [newTeam]}]
        set other [expr {[dict exists $teams $otherName] ? [dict get $teams $otherName] : [newTeam]}]
        dict incr team matches
        dict incr other matches
        switch $result {
            win {
                dict incr team wins
                dict incr team points 3
                dict incr other losses
            }
            loss {
                dict incr team losses
                dict incr other wins
                dict incr other points 3
            }
            draw {
                dict incr team draws
                dict incr team points 1
                dict incr other draws
                dict incr other points 1
            }
        }
        dict set teams $teamName $team
        dict set teams $otherName $other
    }
    close $input
    return $teams
}
