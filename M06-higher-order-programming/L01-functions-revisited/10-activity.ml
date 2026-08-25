(* 
Write `flip : ('a -> 'b -> 'c) -> 'b -> 'a -> 'c` that swaps the argument order 
of a two-argument function.
*)
let flip f x y = f y x
(*=> val flip : ('a -> 'b -> 'c) -> 'b -> 'a -> 'c = <fun> *)

let _ = flip (-) 3 10 (* = 7 *)
(*=> - : int = 7 *)

let _ =
  flip
    (fun x xs -> x :: xs)
    [ 1; 2; 3 ] 0 (* = [0; 1; 2; 3] *)
(*=> - : int list = [0; 1; 2; 3] *)

(* 
`flip` is a tiny but characteristic higher-order combinator: input is a function,
output is a function, and no concrete value of a named type passes through that
the user has to think about.
*)