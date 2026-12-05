<img src="https://raw.githubusercontent.com/rtoal/ple/main/docs/resources/tcl-logo-64.png">

# Tcl Explorations

Tcl comes preinstalled on many Unix-like systems; type `tclsh` to check. Otherwise, you can get it from the [Tcl download page](https://www.tcl-lang.org/software/tcltk/) or use your favorite package manager, e.g. `brew install tcl-tk` on macOS or `apt install tcl` on Debian and Ubuntu.

Programs in this folder have been tested with Tcl 8.6 and can be run from the command line like so:

```
tclsh triple.tcl
```

```
tclsh permutations.tcl I like carrots
```

```
tclsh top_ten_scorers.tcl < ../test/wnba_input
```

To run the tests on a Unix-like shell:

```
./test.sh
```

## About Tcl

Tcl (Tool Command Language, pronounced "tickle") was created by John Ousterhout at UC Berkeley in 1988 as a small language that could be embedded inside other programs to control them. Its design is famously simple: everything is a string, and every statement is a command followed by its arguments, so even `if`, `for`, and `proc` are just commands. Square brackets substitute the result of another command, and curly braces group words without substitution. Tcl became popular together with Tk, its toolkit for building graphical interfaces, and is still used in electronic design automation tools, networking equipment, testing frameworks, and as the scripting language behind Expect.

## Tcl Resources

- [Language Home](https://www.tcl-lang.org)
- [Tcl Commands Manual](https://www.tcl-lang.org/man/tcl8.6/TclCmd/contents.htm)
- [Official Tcl Tutorial](https://www.tcl-lang.org/man/tcl8.6/tutorial/tcltutorial.html)
- [The Tcler's Wiki](https://wiki.tcl-lang.org)
- [Learn Tcl in Y Minutes](https://learnxinyminutes.com/docs/tcl/)
- [Tcl at Rosetta Code](https://rosettacode.org/wiki/Category:Tcl)

## Tcl in Open Source

Browse open source activity in Tcl at:

- [The GitHub Topic Page](https://github.com/topics/tcl)
- [Trending Repositories on GitHub](https://github.com/trending/tcl)

and note that [Tcl itself is open source](https://core.tcl-lang.org/tcl) so please feel free to help out with its development.
