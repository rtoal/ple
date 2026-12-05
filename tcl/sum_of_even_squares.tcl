proc sum_of_even_squares {numbers} {
    set sum 0
    foreach x $numbers {
        if {$x % 2 == 0} {
            incr sum [expr {$x * $x}]
        }
    }
    return $sum
}

proc check {actual expected} {
    if {$actual != $expected} {
        error "Expected $expected but got $actual"
    }
}

check [sum_of_even_squares {}] 0
check [sum_of_even_squares {1}] 0
check [sum_of_even_squares {1 2}] 4
check [sum_of_even_squares {1 2 3}] 4
check [sum_of_even_squares {1 2 3 4}] 20
