sub print-permutations(@a, $n) {
    if $n <= 0 {
        say @a.join("\t");
    } else {
        for ^$n -> $i {
            print-permutations(@a, $n - 1);
            my $j = $n %% 2 ?? 0 !! $i;
            @a[$j, $n] = @a[$n, $j];
        }
        print-permutations(@a, $n - 1);
    }
}

sub MAIN(*@words) {
    print-permutations([@words], @words.elems - 1);
}
