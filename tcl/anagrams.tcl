proc generate_permutations {listVar n} {
    upvar 1 $listVar a
    if {$n == 0} {
        puts [join $a ""]
    } else {
        for {set i 0} {$i < $n} {incr i} {
            generate_permutations a [expr {$n - 1}]
            set j [expr {$n % 2 == 0 ? 0 : $i}]
            set temp [lindex $a $j]
            lset a $j [lindex $a $n]
            lset a $n $temp
        }
        generate_permutations a [expr {$n - 1}]
    }
}

if {$argc != 1} {
    puts stderr "Exactly one argument is required"
    exit 1
}
set letters [split [lindex $argv 0] ""]
generate_permutations letters [expr {[llength $letters] - 1}]
