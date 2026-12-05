#!/usr/bin/env bash
raku anagrams.raku rats | diff ../test/rats_heap_expected - && \
raku clockhands.raku | diff ../test/clockhands_expected - && \
raku hello_world.raku && \
raku permutations.raku I like carrots | diff ../test/carrots_expected - && \
raku sum_of_even_squares.raku && \
raku top_ten_scorers.raku < ../test/wnba_input | diff ../test/wnba_expected - && \
raku triple.raku | diff ../test/triple_expected - && \
raku triple_one_liner.raku | sort -t, -k3n -k1n | diff <(sort -t, -k3n -k1n ../test/triple_expected) - && \
raku wordcount.raku < ../test/wordcount_input | diff ../test/wordcount_expected -

if [ $? -ne 0 ]; then
    echo
    echo "*** RAKU TESTS FAILED ***"
    exit 1
else
    echo
    echo "RAKU TESTS PASSED"
fi
