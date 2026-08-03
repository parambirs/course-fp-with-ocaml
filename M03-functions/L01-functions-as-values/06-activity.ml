(* 
Define `compose : ('b -> 'c) -> ('a -> 'b) -> ('a -> 'c)` that takes two 
functions `g` and `f` and returns the composed function `fun x -> g (f x)`.
*)
let compose g f = fun x -> g (f x)
