set players {}
while {[gets stdin line] >= 0} {
    lassign [split $line ","] team name games points
    if {$games >= 15} {
        lappend players [list $name $team [expr {double($points) / $games}]]
    }
}

foreach player [lrange [lsort -real -decreasing -index 2 $players] 0 9] {
    lassign $player name team ppg
    puts [format "%-22s%-4s%8.2f" $name $team $ppg]
}
