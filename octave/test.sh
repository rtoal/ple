#!/usr/bin/env bash
octave-cli -q anagrams.m rats | diff ../test/rats_heap_expected - && \
octave-cli -q clockhands.m | diff ../test/clockhands_expected - && \
octave-cli -q hello_world.m && \
octave-cli -q permutations.m I like carrots | diff ../test/carrots_expected - && \
octave-cli -q sum_of_even_squares.m && \
octave-cli -q top_ten_scorers.m < ../test/wnba_input | diff ../test/wnba_expected - && \
octave-cli -q triple.m | diff ../test/triple_expected - && \
octave-cli -q triple_loops.m | diff ../test/triple_expected - && \
octave-cli -q wordcount.m < ../test/wordcount_ascii_input | diff ../test/wordcount_ascii_expected -

if [ $? -ne 0 ]; then
    echo
    echo "*** OCTAVE TESTS FAILED ***"
    exit 1
else
    echo
    echo "OCTAVE TESTS PASSED"
fi
