type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr

(* 
Pattern matching with type refinement
*)

(* 
1. Why the naive version fails. The obvious `'a expr -> 'a` does not type-check:
*)
let rec eval : 'a expr -> 'a = function
  | Int_lit n -> n    (* this branch needs 'a = int *)
  | Bool_lit b -> b   (* this branch needs 'a = bool *)
  (* ... and the other constructors ... *)
(*=> 
Error: This pattern matches values of type bool expr
       but a pattern was expected which matches values of type int expr
       Type bool is not compatible with type int *)  
(* 
Without help, OCaml fixes a _single_ `'a` across the whole match. `Int_lit`
forces `'a = int`; `Bool_lit` forces `'a = bool`: they conflict, so it is a
type error.
*)

(* 
Pattern matching: type refinement

The fix is the `type a.` annotation: it lets `a` be a _different_ type in each
branch. With it, OCaml's pattern matching _refines_ the type index per case: 
each branch knows which constructor fired and specialises `a` accordingly.
*)
let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (a, b) -> eval a + eval b
  | If (c, t, e) -> if eval c then eval t else eval e
(*=> val eval : 'a expr -> 'a = <fun> *)

let _ = eval (Add (Int_lit 3, Int_lit 4))
(*=> - : int = 7 *)

let _ = eval (If (Bool_lit true, Int_lit 5, Int_lit 10))
(*=> - : int = 5 *)

(* 
Few new things:

- `type a. ...` is a _locally abstract type_ annotation: "for any `a`, this 
  function takes an `a expr` and returns an `a`"
- Each case refines `a`: `Int_lit n -> n` forces `a = int`, so `n : int`
  matches the return type

The `type a. ...` syntax says "this function is polymorphic in `a`, and inside
the body `a` is an abstract type". Why is it needed here, when most OCaml 
functions need no annotation at all? Because `eval` does _polymorphic recursion_:
it calls itself at a _different type_ than the one it was called at.

In the `If` case, the condition `c` is a `bool expr` even when the whole `If` is
an `int expr`, so `eval c` recurses at `bool` while the outer call is at `int`.
OCaml's automatic inference assumes a recursive function calls itself at the 
_same_ type (that assumption is what keeps the inference decidable), so it cannot
work this case out on its own. The `type a.` annotation supplies the type up 
front, and that is exactly what lets each branch refine `a` independently. This
is one of the few places in OCaml where an annotation is not optional.
*)
