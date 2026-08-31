let counter = ref 0
(*=> val counter : int ref = {contents = 0} *)

let get_next () =
  counter := !counter + 1;
  !counter
(*=> val get_next : unit -> int = <fun> *)

let _ = get_next ()
(*=> - : int = 1 *)

let _ = get_next ()
(*=> - : int = 2 *)

let _ = get_next ()
(*=> - : int = 3 *)

(* 
The same expression `get_next ()` produces three different answers in succession.
There is no way to predict the answer of a call to `get_next ()` without knowing
how many times it has been called before.

- `get_next ()` is *not* equal to `get_next ()`
- You can't replace a call by its result without changing behaviour
- The cost of mutation: the equational reasoning we had with pure functions (e.g.
  `let f x = x + 1` is gone for code that touches a `ref`.

`get_next ()` is not the name of a value; it is the name of an *action*. You can 
no longer inline a call to `get_next ()` without thinking about whether inlining 
changes how many times the function is called.

This is why OCaml is *functional-first*. The default discipline is to write pure
code, where equational reasoning holds, and to isolate mutation behind a small
surface area when it is needed.
*)

(* 
When ref is the right tool

- Imperative-flavoured loops: counters, accumulators. `for` loops in OCaml usually
  go hand in hand with refs and arrays: this is the imperative corner of the
  language, and you use it where the algorithm wants it.
- Caches: memoization tables across calls. A `Hashtbl.t` is itself mutable; you
  reach for it directly without wrapping in a `ref`. A small inline cache, on the
  other hand, is often a `ref` of an option or a list.
- Shared mutable structure: Building a structure where several pointers see the
  same updates: a graph with cycles, doubly-linked lists, an AST node whose forward
  reference is filled in _after_ the surrounding tree is built (this last is
  called _backpatching_ in compiler pipelines).
- Mutation interop: Code that talks to GUI toolkits, network callbacks, or any
  C library expects to push state into the world rather than return it from a
  function. 

Most everyday OCaml uses no `ref`s; reach only when the alternative is awkward.
*)
