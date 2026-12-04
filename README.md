Functional Programming with OCaml
=================================

Run OCaml REPL on Mac
---------------------

```sh
rlwrap ocaml
```

The REPL is also called _toplevel_.

Treat all warnings as errors in toplevel
----------------------------------------

```
#warnings "+a";;
#warn_error "+a";;
```

Attribution and license
-----------------------

These are my personal study notes and code for *Functional Programming with
OCaml* (NPTEL, July 2026) by KC Sivaramakrishnan, IIT Madras.

- Course website: https://onlinecourses.nptel.ac.in/e-learning/course/noc26_cs90
- Course book: https://fplaunchpad.org/ocaml_nptel

The original course material is licensed under
[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/).
This repository contains adaptations of that material (notes, condensed
text, and code examples that may have been modified), and is released under
the same license. See [LICENSE](LICENSE). Non-commercial use only.

I am not affiliated with the course authors, NPTEL, or IIT Madras. All credit
for the course material goes to them; any errors are mine.

Recommended books
-----------------

- https://cs3110.github.io/textbook/cover.html
- https://dev.realworldocaml.org/
- https://johnwhitington.net/ocamlfromtheverybeginning/

Installing OxCaml
-----------------

```
# Update to make sure you get the latest version of all packages
opam update --all
# This may take some time to install
opam switch create 5.2.0+ox --repos ox=git+https://github.com/oxcaml/opam-repository.git,default
eval $(opam env --switch 5.2.0+ox)
```
