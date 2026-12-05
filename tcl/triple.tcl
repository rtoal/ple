for {set c 1} {$c <= 40} {incr c} {
    for {set b 1} {$b < $c} {incr b} {
        for {set a 1} {$a < $b} {incr a} {
            if {$a * $a + $b * $b == $c * $c} {
                puts "$a, $b, $c"
            }
        }
    }
}
