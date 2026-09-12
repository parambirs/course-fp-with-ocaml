(* 
A _heterogeneous list_ (an "hlist") is a list whose elements may have different
types, all tracked at the type level. We pair the hlist with a _list of witnesses_,
one per element. The result is a clean answer to "how do I write a generic 
operation across a fixed-but-mixed collection of typed values?"

This pattern is the engine behind OCaml's `Format` module: every `%d`, `%s`, `%b`
in a format string is a witness, and `printf` folds across them.

Why we need hlists?

- Ordinary `list`: every element has the same type
- Tuple: a fixed shape, but no recursion across elements
- hlist: each element can have a different type, *and* you can recurse across them.

Use cases:
- Database rows where each column has a known type
- Function arguments with a known number and pattern of types
- Heterogeneous configuration bundles
- The implementation of typed `printf`
*)
type _ hlist =
  | HNil : unit hlist
  | HCons : 'a * 'rest hlist -> ('a * 'rest) hlist

let hl : (int * (string * (bool * unit))) hlist =
  HCons (42, HCons ("hi", HCons (true, HNil)))

(* 
- `HNil : unit hlist` is the base case
- `HCons (x, rest) : ('a * 'rest) hlist` records `x`'s type as the _head_ of
  the index pair
- The type `(int * (string * (bool * unit))) hlist` says "an int, then a string,
  then a bool, then end"
*)

(* 
Pattern-matching an hlist - A function that pulls the head off an hlist must use
`type a r.` to allow refinement, just like every GADT pattern match:
*)
let hhead : type a r. (a * r) hlist -> a = function
  | HCons (x, _) -> x
(*=> val hhead : ('a * 'r) hlist -> 'a = <fun> *)

let _ = hhead hl
(*=> - : int = 42 *)

(* 
The signature says: given an hlist whose index starts with `a`, return an `a`.
The compiler refines `a` to the head's type at this branch.

The function's type `(a * r) hlist -> a` rules out applying `hhead` to `HNil`,
because `unit` does not match the shape of `a * r`. The compiler verifies this
at the call site: you cannot accidentally take the head of an empty hlist.
*)
