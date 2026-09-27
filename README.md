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

Links
-----

- Course website: https://onlinecourses.nptel.ac.in/e-learning/course/noc26_cs90
- Course book: https://fplaunchpad.org/ocaml_nptel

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
