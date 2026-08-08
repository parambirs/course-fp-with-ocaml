(* 
Most infix operators in OCaml has a prefix form, obtained by surrounding it in
parentheses. `(+)` is the function corresponding to `+`; `( * ) to `*`, `(<)`, 
`(^)`, `(&&)` etc.

This means you can partial-apply operators too. For instance, 
	`List.fold_left (+) 0 xs`
to sum a list.

The one syntactic curiosity is the multiplication operator. `(*)` on its own
would be parsed as the start of a block comment `(*`, so OCaml requires a 
space: `( * )`.
*)

let increment = (+) 1
(*=> val increment : int -> int = <fun> *)

let double = ( * ) 2
(*=> val double : int -> int = <fun> *)

let _ = increment 5
(*=> - : int = 6 *)

let _ = double 5
(*=> - : int = 10 *)
