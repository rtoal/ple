my %counts;
for $*IN.lines -> $line {
    %counts{$_}++ for $line.lc.comb(/<[\w'’] - [\d_]>+/);
}
for %counts.sort -> (:key($word), :value($count)) {
    say "$word $count";
}
