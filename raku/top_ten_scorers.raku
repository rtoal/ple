my @players = gather for $*IN.lines {
    my ($team, $name, $games, $points) = .split(',');
    take ($name, $team, $points / $games) if $games >= 15;
}

for @players.sort(-*[2]).head(10) -> ($name, $team, $ppg) {
    printf "%-22s%-4s%8.2f\n", $name, $team, $ppg;
}
