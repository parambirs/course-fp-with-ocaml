let xs = [ 1; 2; 3 ]
(*=> val xs : int list = [1; 2; 3] *)

let ys = 0 :: xs
(*=> val ys : int list = [0; 1; 2; 3] *)

let _ = xs
(*=> - : int list = [1; 2; 3] *)

(* 
The expression `0 :: xs` is "cons": it builds a new list whose first element
is `0` and whose tail is `xs`.

The runtime does not copy `xs` when it builds `ys`; it just points to the 
existing list. Both `xs` and `ys` live in memory at the same time, sharing the
`[1; 2; 3]` portion. This is called a persistent or purely functional data
structure.
*)

let zs = xs @ [ 4 ]		(* @ = list append *)
(*=> val zs : int list = [1; 2; 3; 4] *)

let _ = xs
(*=> - : int list = [1; 2; 3] *)
