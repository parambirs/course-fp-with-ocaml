type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Mul : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
  | Eq_int : int expr * int expr -> bool expr

(* 
`Add` and `Mul` require both their sub-expressions to have type `int expr`. You
cannot construct `Add (Bool_lit true, Int_lit 5)`: the first argument's type
does not match what `Add` expects.

`If`'s condition is `bool expr` (since you need a boolean to branch on), and the
two branches share a parameter `'a`: whatever type the "then" branch has, the
"else" branch must have the same. 

This is the design pattern for typed embedded languages: the compiler turns the
OCaml type system into a type checker for the embedded language.
*)
