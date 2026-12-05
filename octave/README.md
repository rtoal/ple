<img src="https://raw.githubusercontent.com/rtoal/ple/main/docs/resources/octave-logo-64.png">

# Octave Explorations

GNU Octave is free, so you can install it from the [Octave download page](https://octave.org/download) or use your favorite package manager, e.g. `brew install octave` on macOS or `apt install octave` on Debian and Ubuntu. You can also try Octave in your browser at [Octave Online](https://octave-online.net).

Programs in this folder have been tested with GNU Octave 8.4 and can be run from the command line like so:

```
octave-cli triple.m
```

```
octave-cli permutations.m I like carrots
```

```
octave-cli top_ten_scorers.m < ../test/wnba_input
```

To run the tests on a Unix-like shell:

```
./test.sh
```

## About Octave

GNU Octave is a language for numerical computing that is mostly compatible with MATLAB, so most MATLAB programs run in Octave without changes. It was started in 1988 by James B. Rawlings and John G. Ekerdt as companion software for a chemical reactor design textbook, and John W. Eaton began full development in 1992. It is named after Octave Levenspiel, a chemical engineering professor known for his quick back-of-the-envelope calculations. Like MATLAB, everything in Octave is a matrix, and most operations work on whole arrays at once, so loops can often be replaced by vectorized expressions and logical indexing (compare `triple.m` with `triple_loops.m`). Octave also adds some conveniences that MATLAB lacks, such as `+=` and `++` operators, `!=` for not-equal, `#` comments, double-quoted strings with escape sequences, and specific block endings like `endfor` and `endif`. Octave is part of the GNU Project and is used widely in teaching, science, engineering, and machine learning.

## Octave Resources

- [Language Home](https://octave.org)
- [Octave Documentation](https://docs.octave.org/latest/)
- [Octave Wiki](https://wiki.octave.org)
- [Differences Between Octave and MATLAB](https://en.wikibooks.org/wiki/MATLAB_Programming/Differences_between_Octave_and_MATLAB)
- [Learn MATLAB in Y Minutes](https://learnxinyminutes.com/docs/matlab/) (nearly all of it applies to Octave)
- [Octave at Rosetta Code](https://rosettacode.org/wiki/Category:Octave)

## Octave in Open Source

Browse open source activity in Octave at:

- [The GitHub Topic Page](https://github.com/topics/octave)
- [Octave Packages](https://gnu-octave.github.io/packages/)

and note that [Octave itself is open source](https://github.com/gnu-octave/octave) so please feel free to help out with its development.
