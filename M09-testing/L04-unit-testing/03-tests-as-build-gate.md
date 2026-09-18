Tests as a build gate
=====================

The real payoff is not running tests by hand; it is running them _automatically,
on every change_. 

In a `dune` project the tests live in their own directory with a `(test ...)`
stanza:

    (test
      (name test_stack)
      (libraries ounit2 my_library))

`dune runtest` builds whatever is stale, runs the test executable, and shows
its output. If a test fails, `dune` exits non-zero: a failing test breaks the
build, exactly the way a type error does. Wire `dune runtest` into continuous
integration and a broken contract can no longer reach `main` unnoticed.
