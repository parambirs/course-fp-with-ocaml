A monad is a reusable way to _simulate an effect_ in otherwise pure code: fix
the carrier type `'a t`, and the one `return`/`bind`/`let*` interface starts
behaving like that effect. 

Effects that are "just a monad" too:
- state: a cell threaded through the chain
- concurrency: `'a Lwt.t`, `'a Eio.Promise.t` (`async`/`await`) 
- probabilistic choice: a distribution monad
- reversible/backtracking computation, logging, parsing, ...

No `ref`, no mutation: the effect lives in the _type_, the plumbing in `bind`.

# Threading state, not mutating it

A _stateful computation_ producing an `'a` is a function from the current state
to a pair of (value, new state): `state -> 'a * state`. This is the carrier 
`'a t` of the state monad, and it plays the same role that `'a option` played in
the option monad and `'a list` in the list monad: each monad is "a value of 
shape `'a t` plus `return` and `bind`", and here the shape happens to be a 
_function_ rather than a data structure.

There is no mutable cell anywhere; each step takes the state in and hands the 
next state out, and `bind` is what lines the output of one step up with the 
input of the next.

- `return x`: produce `x`, leave the state alone.
- `bind m f`: run `m` on the state, feed its _output_ state into `f`. The 
  threading is automatic and sequential.
- Two new operations read and write the state:
  - `get`: hand the current state back _as the value_.
  - `set s`: replace the state with `s`, produce `()`.
