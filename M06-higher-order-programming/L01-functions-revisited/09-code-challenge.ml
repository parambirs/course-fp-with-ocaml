(* 
Write `apply_n : int -> ('a -> 'a) -> 'a -> 'a` that applies `f` to `x`, `n` 
times. So `apply_n 3 f x` is `f (f (f x))`, and `apply_n 0 f x` is just `x`.
*)
let rec apply_n n f x =
	if n = 0 then x else apply_n (n - 1) f (f x)
(*=> val apply_n : int -> ('a -> 'a) -> 'a -> 'a = <fun> *)
