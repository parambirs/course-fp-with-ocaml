(* 
A function can return *another* function, which itself can return another
function, and so on. In fact this is exactly what multi-argument functions in
OCaml are: a chain of one-argument functions, each returning the next.
*)
let curry3 f x y z = f (x, y, z)
(*=> val curry3 : ('a * 'b * 'c -> 'd) -> 'a -> 'b -> 'c -> 'd = <fun> *)

let dist3 (x, y, z) = 
	sqrt (float_of_int ((x * x) + (y * y) + (z * z)))
(*=> val dist3 : int * int * int -> float = <fun> *)

let _ = curry3 dist3 3 4 12
(*=> - : float = 13. *)

(* 
"Currying" is the term for the technique of turning an `n`-argument function
into a chain of `n` one-argument functions. 

The point of the example above is the demonstration that *functions are values 
you can shape and reshape at will*. You can repackage them, partially apply them, 
pass them to other functions that then partially apply them, and so on. 
*)
