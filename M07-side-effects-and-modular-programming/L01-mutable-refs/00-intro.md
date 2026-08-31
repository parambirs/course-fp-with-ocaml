- M1-M6: every value immutable. Fresh state = fresh value
- Functional-style payoff:
  - `f x` gives the same answer wherever you call it
  - reasoning reduces to substitution
  - the compiler can inline and reorder freely

- But sometimes mutation is the right tool
  - A web server: request counter across requests
  - A memoization table: cached results across calls
  - A long-lived event loop: connection pool that grows and shrinks
  - None of these are _impossible_ to express without mutation, but threading
    the state through every call by hand is noisier than it needs to be.

OCaml's stance (unlike Haskell): mutation **available**, not the default

# Side effects

A _side effect_ is anything an expression does besides return a value:
  - **State**: mutable cells, mutable record fields, arrays
  - **Exceptions**: control-flow escapes
  - **I/O**: `print_endline`, file and network access
  - **Non-termination**: a loop that never returns

Each lets you do things pure functions cannot, and each costs you equational
reasoning.

In 2012, Knight Capital had a buggy deployment that made them lose 440 million
dollars in 45 minutes. The SEC's account reads like a parable about mutable
state: nothing in any one server's code was wrong; the _combination_ of mutations
across machines was. 

Pure values cannot disagree with each other; mutable state can, and at scale it
eventually does.
