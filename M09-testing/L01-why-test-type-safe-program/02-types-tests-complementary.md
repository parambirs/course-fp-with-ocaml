Types and tests are complementary
=================================

Types are _cheap_. The compiler runs them every time you build, on every line of
code. They scale to large codebases automatically. They catch a specific _category_
of mistake on _every_ code path without needing examples.

Tests are _expensive_ by comparison. Each test you write covers a specific
scenario; you have to author it, run it, maintain it as the code evolves. But
tests can express what types cannot. The test `assert (sort [3; 1; 2] = [1; 2; 3])`
says, in code, what the function is _supposed to do_; the type system, by design,
cannot say that. The job of tests is to encode behaviour that the type system
has no vocabulary for.

Catches                         Types           Tests
------------------------------  --------------  ----------------
Type errors                     yes             (incidentally)
Exhaustiveness                  yes (warnings)  (incidentally)
Parametricity-forced shape      yes             no
Wrong output for a known input  no              yes
Off-by-one in a loop bound      no              yes
Swapped same-typed arguments    no              yes
Performance regressions         no              yes (benchmarks)

_Validation is the process of building our confidence in correct program
behaviour_. 

Validation is broader than testing:
- **Social methods**: code review, pair programming, walkthroughs.
    - Inspection finds faults tests miss; a human asks "why is this safe?"
- **Formal methods**: mathematical proofs that code meets a spec; types are the
  everyday, automated end of this road.
- **Testing**: run the program on chosen inputs, check the output.
    - Cheapest evidence per unit of effort.
