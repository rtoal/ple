use Test;

sub sum-of-even-squares(@a) {
    [+] @a.grep(* %% 2).map(*²)
}

is sum-of-even-squares([]), 0;
is sum-of-even-squares([1]), 0;
is sum-of-even-squares([1, 2]), 4;
is sum-of-even-squares([1, 2, 3]), 4;
is sum-of-even-squares([1, 2, 3, 4]), 20;
done-testing;
