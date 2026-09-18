Unit testing
============

A __unit test__ checks one _unit_ of code: a single function, or a single module,
exercised in isolation against its specification. The check is small, fast, and
repeatable: fixed inputs, an expected result, and a comparison between the two.
__Unit testing__ is the practice of writing many such checks and running them
together. It is the most local level of testing: a unit test exercises one
function on its own, as opposed to _integration_ testing (do the functions work
together?) and _system_ testing (does the whole program meet its requirements?).
Bugs are cheapest to find at the unit level, because a failing unit test points
at one function, not at a whole pipeline.

This lecture turns a case table into something a project can live with: a _suite_
of named unit tests, run by a _runner_ that reports which ones failed, wired 
into the build so the tests run on every change. The tool we use is OUnit2. The
vocabulary (case, suite, fixture) and the ideas (independence, positive-and-
negative, the build gate) transfer to Alcotest, to `ppx_inline_test`, to JUnit
and pytest.

Vocabulary
----------

A __test case__ is a single named scenario: a fixed input, an expected result,
and the comparison between them. "Push three items, then peek, and see the third"
is one case.

A __test suite__ is a collection of cases run together. The suite is the unit
of execution: you run a suite, and the framework reports how many passed, how
many failed, and where.

A __test fixture__ is the setup (and teardown) that runs around each case so it
starts from a known state. For a stack, the fixture is "a fresh empty stack". 
Fixtures keep cases short and, crucially, _independent_.

