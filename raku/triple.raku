for 1..40 -> $c {
    for 1..^$c -> $b {
        for 1..^$b -> $a {
            say "$a, $b, $c" if $a² + $b² == $c²;
        }
    }
}
