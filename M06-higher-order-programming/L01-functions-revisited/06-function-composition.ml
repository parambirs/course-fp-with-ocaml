(* 
If you have two functions `f : 'b -> 'c` and `g : 'a -> 'b`, you can build a new
function `fun x -> f (g x)` that runs `g` first and then `f`. This is *function
composition*, and it is so common that it has its own name in mathematics:

		(f . g)(x) = f(g(x))

In OCaml, the standard library does *not* provide a composition operator by 
default (some projects define one as `(>>)` or `(<<)`), but you can write one
yourself in a single line:
*)
let compose f g = fun x -> f (g x)
(*=> val compose : ('b -> 'c) -> ('a -> 'b) -> 'a -> 'c = <fun> *)

let square = fun x -> x * x
let inc = fun x -> x + 1
let square_then_inc = compose inc square
(*=> val square_then_inc : int -> int = <fun> *)

let _ = square_then_inc 4
(*=> - : int = 17 *)

(* 
Read as: "given a function from 'b to 'c, and a function from 'a to 'b, produce
a function from 'a to 'c."

Composition is a *function that takes two functions and returns a function*. It
is higher-order on both ends.
*)
