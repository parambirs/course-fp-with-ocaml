(* 
Define `compose3` that takes three functions `h`, `g`, `f` and returns the composed 
function `fun x -> h (g (f x))`. *)
let compose3 h g f = fun x -> h (g (f x))
(*=> val compose3 : ('a -> 'b) -> ('c -> 'a) -> ('d -> 'c) -> 'd -> 'b = <fun> *)

(* 
n-fold application

Write `apply_n : int -> ('a -> 'a) -> 'a -> 'a` so that `apply_n n f x` computes 
`f (f (... (f x)))` with `n` applications of `f`. For `n <= 0`, return x 
unchanged. Note the payoff of the argument order: `apply_n 5 ((+) 1)` is itself 
a function, "add 5 the slow way."
*)
let rec apply_n n f x = 
	if n <= 0 then x
	else apply_n (n - 1) f (f x)
