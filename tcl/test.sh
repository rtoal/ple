#!/usr/bin/env bash
tclsh anagrams.tcl rats | diff ../test/rats_heap_expected - && \
tclsh clockhands.tcl | diff ../test/clockhands_expected - && \
tclsh hello_world.tcl && \
tclsh permutations.tcl I like carrots | diff ../test/carrots_expected - && \
tclsh sum_of_even_squares.tcl && \
tclsh top_ten_scorers.tcl < ../test/wnba_input | diff ../test/wnba_expected - && \
tclsh triple.tcl | diff ../test/triple_expected - && \
tclsh wordcount.tcl < ../test/wordcount_input | diff ../test/wordcount_expected -

if [ $? -ne 0 ]; then
    echo
    echo "*** TCL TESTS FAILED ***"
    exit 1
else
    echo
    echo "TCL TESTS PASSED"
fi
