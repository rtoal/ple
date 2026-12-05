proc print_permutations {listVar n} {
    upvar 1 $listVar a
    if {$n <= 0} {
        puts [join $a "\t"]
    } else {
        for {set i 0} {$i < $n} {incr i} {
            print_permutations a [expr {$n - 1}]
            set j [expr {$n % 2 == 0 ? 0 : $i}]
            set temp [lindex $a $j]
            lset a $j [lindex $a $n]
            lset a $n $temp
        }
        print_permutations a [expr {$n - 1}]
    }
}

set words $argv
print_permutations words [expr {[llength $words] - 1}]
