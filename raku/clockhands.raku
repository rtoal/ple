for ^11 -> $i {
    my $t = (43200 * $i + 21600) div 11;
    my ($h, $m, $s) = $t div 3600, $t div 60 % 60, $t % 60;
    printf "%02d:%02d:%02d\n", $h || 12, $m, $s;
}
