for {set i 0} {$i < 11} {incr i} {
    set t [expr {(43200 * $i + 21600) / 11}]
    set h [expr {$t / 3600}]
    set m [expr {$t / 60 % 60}]
    set s [expr {$t % 60}]
    puts [format "%02d:%02d:%02d" [expr {$h == 0 ? 12 : $h}] $m $s]
}
