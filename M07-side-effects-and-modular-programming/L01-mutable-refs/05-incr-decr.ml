(* 
A ref of `int` is so common that the standard library gives you two shortcuts:
*)
let n = ref 0

let () = incr n
let () = incr n
let () = incr n

let _ = !n
(*=> - : int = 3 *)

let () = decr n
let _ = !n
(*=> - : int = 2 *)

(* 
`incr r` is shorthand for `r := !r + 1`;
`decr r` is shorthand for `r := !r - 1`

They are mildly more readable in counter-style code. Otherwise the difference
is cosmetic.
*)
