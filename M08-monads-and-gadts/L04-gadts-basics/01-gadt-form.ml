(* 
Ordinary parameterised variant: same parameter for all constructors
*)
type 'a tree = 
  | Leaf 
  | Node of 'a tree * 'a * 'a tree
(* 
Here `'a tree` is uniformly indexed: every `Leaf` and every `Node` inside an
`'a tree` value uses the same `'a`.

If `'a = int`, then the `Node` values carry `int`s; if `'a = string`, they carry
strings. The constructors do not choose their own type index. The compiler does
not distinguish "tree of int" from "tree of string" except by tracking `'a`.

But sometimes the constructors need to choose their own indices independently.
That is the case GADTs handle.
*)

(* 
The GADT form:
*)
type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
(* 
The `_` in `type _ expr` is a placeholder; each constructor decides what fills 
it in.
*)

(* 
Concretely:
- `Int_lit n` is a value of type `int expr`. So `Int_lit 3 : int expr`.
- `Bool_lit b` is a value of type `bool expr`. So `Bool_lit true : bool expr`.
- `Add (a, b)` is a value of type `int expr`, _and_ it can only be built if both
  `a` and `b` already have type `int expr`. You cannot pass an `int expr` and a
  `bool expr` to `Add`.
- `If (c, t, e)` is a value of type `'a expr` for some `'a`, with the constraint
  that the condition is `bool expr` and the two branches share the same `'a`.

This is what we mean by "type-level information". The constructor not only tags
the data; it pins down the _type_ of the value, and the compiler uses that
information at compile time.
*)

(* 
What we get: type-safe construction
*)
