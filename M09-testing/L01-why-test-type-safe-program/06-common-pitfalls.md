Common pitfalls
===============

Mental traps to watch for as you build a testing habit on top of an OCaml
codebase.

Pitfall 1: trusting the compiler too much
-----------------------------------------
"It compiles" is not "it works". Get into the habit of writing at least one test
per function before you trust it.

Pitfall 2: testing only the cases your code already handles
-----------------------------------------------------------
The most dangerous tests are the ones written by inspecting the implementation
and confirming it does what it does. Test against the _spec_, not just against
the code's existing branches.

Pitfall 3: writing tests after every bug, never before
------------------------------------------------------
It is fine to add a regression test after a bug, but they should not be the only
tests in your suite. Write tests against intended behaviour, not just against
past bugs.

Pitfall 4: equating "all tests pass" with "no bugs"
---------------------------------------------------
The test suite tells you the cases you tried did not fail. It does not tell you
the cases you did not try are fine. Systematic test-case design, PBT, and
code coverage tools (`bisect_ppx`) help close that gap, but never fully.
