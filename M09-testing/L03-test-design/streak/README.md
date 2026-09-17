streak
======

A project demonstrating use of bisect_ppx for instrumenting the code and checking
code coverage of the test suite.

Run test suite
--------------

```
dune runtest
```

```
dune runtest --instrument-with bisect_ppx
```

Show Bisect-ppx reports
-----------------------

```
bisect-ppx-report summary
```

```
bisect-ppx-report html 
```
