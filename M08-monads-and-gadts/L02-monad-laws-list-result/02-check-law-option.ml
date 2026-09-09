(* 
A worked check of left identity on `option`, with concrete values.

left identity   | bind (return x) f  ===  f x

left identity    | let* x = return v in f x ===
                   f v

`return 5` for `option` is `Some 5`; binding it into `f` equals calling `f 5`
directly.
*)
let ( let* ) = Option.bind

let f x = if x > 0 then Some (x * 10) else None

let lhs = 
  let* x = Some 5 in
  f x
(*=> val lhs : int option = Some 50 *)

let rhs = f 5
(*=> val rhs : int option = Some 50 *)

let _ = lhs = rhs
(*=> - : bool = true *)

(* 
The laws are worth recognising (they are why category theorists like monads),
but day-to-day OCaml rarely turns on them.

The one to remember is associativity: it is why `let* a in let* b in let* c in ...`
is unambiguous and why carving a sub-chain into a helper is always safe.
*)
