sub generate-permutations(@a, $n) {
    if $n == 0 {
        say @a.join;
    } else {
        for ^$n -> $i {
            generate-permutations(@a, $n - 1);
            my $j = $n %% 2 ?? 0 !! $i;
            @a[$j, $n] = @a[$n, $j];
        }
        generate-permutations(@a, $n - 1);
    }
}

sub MAIN(Str $word) {
    generate-permutations($word.comb.Array, $word.chars - 1);
}
