(* 
We added `Less : int expr * int expr -> bool expr` above. Change it to the 
polymorphic `Less : 'a expr * 'a expr -> bool expr` and rebuild `eval`.

- Does it still compile? (Try it; the answer may surprise you.)
  Yes it does!

- What does `Less (Bool_lit false, Bool_lit true)` evaluate to?
  `- : bool = true`

- Is the looser language an improvement? Why or why not?

*)

type _ expr =
  | Int_lit : int -> int expr
  | Bool_lit : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Mul : int expr * int expr -> int expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
  | Eq_int : int expr * int expr -> bool expr
  | Less : 'a expr * 'a expr -> bool expr

let rec eval : type a. a expr -> a = function
  | Int_lit n -> n
  | Bool_lit b -> b
  | Add (a, b) -> eval a + eval b
  | Mul (a, b) -> eval a * eval b
  | Eq_int (a, b) -> eval a = eval b
  | If (c, t, e) -> if eval c then eval t else eval e
  | Less (a, b) -> eval a < eval b

let _ = eval (Less (Bool_lit false, Bool_lit true))
(*=> - : bool = true *)

(* 
Activity discussion

- OCaml's `<` is the _polymorphic_ structural comparison, defined at every type.
- Structurally, `false < true`
- The improvement is illusory: the type stopped encoding intent. With function
  values in the language, `<` would _raise_ at runtime.

To order only some types, two designs:
- Witness: pass an ordering witness alongside (a GADT of ordered types)
- Specialise: one constructor per ordered type (`Less`, `Less_float`).

The right balance is application specific. For a calculator, "tight" is fine.
For a richer language, you may need ordering witnesses or other extensions.
*)
