fconfigure stdin -encoding utf-8
fconfigure stdout -encoding utf-8

set counts [dict create]
while {[gets stdin line] >= 0} {
    foreach word [regexp -all -inline {[[:alpha:]'’]+} [string tolower $line]] {
        dict incr counts $word
    }
}

foreach word [lsort [dict keys $counts]] {
    puts "$word [dict get $counts $word]"
}
