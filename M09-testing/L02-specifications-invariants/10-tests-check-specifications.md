Specifications are what tests check
===================================

Every clause of a specification is an obligation, and every obligation is 
something a test can check:

- A _returns clause_ plus an _example clause_ hand you concrete test cases
  nearly verbatim: `index_of "b" ["a"; "b"; "c"] = 1` wants to be an assertion.
- A _raises_ clause is a negative test: call it with the bad input, assert that
  exactly the promised exception comes out.
- A _requires clause_ tells you which inputs _not_ to waste tests on, and warns
  you that nothing is promised there.
- A _representation invariant_ is a property every operation must preserve; 
  `rep_ok` is the checking code, and a test suite can hammer the module with
  operations while `rep_ok` stands guard.

