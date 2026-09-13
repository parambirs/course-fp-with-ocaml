(* 
The module 5 AST had two features ours leaves out: a `Var` for variables and a
`Let_in` that bound one, carrying an _optional_ type annotation (`ty option`).

A `Var "x"` has whatever type `x` was bound to, and to keep that _static_ the
compiler must track a _typed environment_. One clean way to get `let` with no
named environment at all is _higher-order abstract syntax_ (HOAS): make the body
of the binding an OCaml function, so OCaml's own variables stand in for the
language's
*)

type _ expr =
  | Int_lit : int -> int expr
  | Add : int expr * int expr -> int expr
  | Let : 'a expr * ('a expr -> 'b expr) -> 'b expr

let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Add (a, b) -> eval a + eval b
  | Let (e, body) -> eval (body e)

(* let x = 10 in x + 5 *)
let _ = eval (Let (Int_lit 10, fun x -> Add (x, Int_lit 5)))
(*=> - : int = 15 *)

(* 
The body is an ordinary OCaml function, so OCaml's own variables stand in for 
the language's, fully typed: `Let (Int_lit 10, fun x -> ...)` gives `x : int expr`,
and using `x` where a `bool expr` is wanted would not compile.

Named variables with fully static types instead need the typed environment
mentioned above, which is where dependently typed languages (Agda, Idris, F* )
and OCaml's own typed-tagless interpreters go next. That is one step past where
this course stops.
*)
