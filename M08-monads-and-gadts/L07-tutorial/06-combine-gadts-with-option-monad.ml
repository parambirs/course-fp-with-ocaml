(* 
Combining GADTs with the option monad

Real interpreters have runtime failures (division by zero, missing variable,
stack overflow). The option monad is the natural way to add a layer of
fallibility.

GADT rules out type errors at compile time; the option monad handles the runtime
"divide by zero" case.
*)

type _ expr =
  | Int_lit : int -> int expr
  | Div : int expr * int expr -> int expr

let ( let* ) = Option.bind

let rec eval_safe : type a. a expr -> a option = function
  | Int_lit n -> Some n
  | Div (a, b) ->
      let* x = eval_safe a in
      let* y = eval_safe b in
      if y = 0 then None else Some (x / y)

let _ = eval_safe (Div (Int_lit 10, Int_lit 2))
(*=> - : int option = Some 5 *)

let _ = eval_safe (Div (Int_lit 10, Int_lit 0))
(*=> - : int option = None *)

(* 
For a real interpreter you would pick `result` over `option` so that the error
case carries a useful message ("divide by zero at expression 4711"). The shape
of the code is identical: `let*` chains, GADT pattern matching with `type a. ...`,
runtime checks in the constructor cases that can fail.
*)

(* 
This is the design pattern for a serious typed interpreter: GADTs at the type
level to rule out type errors, monads at the value level to handle runtime
errors cleanly.
*)
