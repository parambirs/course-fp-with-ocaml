(* 
In OCaml, a function with multiple arguments is secretly a _chain_ of one-argument
functions. This shape is called _currying_, after the logician Haskell Curry (the
same person the Haskell language is named for), and it makes a useful trick 
available: _partial application_, supplying some of the arguments and getting
back a function that wants the rest.
*)

let add x y = x + y
(*=> val add : int -> int -> int = <fun> *)

(* 
The type is `int -> int -> int`. There are two ways to read that type.

The first reading is the everyday one: "a function that takes two `int`s and
returns an `int`". That is how you will read it ninety-nine percent of the time.

The second reading takes the type signature literally. `->` is right-associative,
so `int -> int -> int` parses as `int -> (int -> int)`. Under that parse, `add`
is a function that takes _one_ `int` and returns _another function_ of type
`int -> int`. The "returned function" is the one that does the actual addition.

The desugaring of `let add x y = x + y` is literally `let add = fun x -> fun y ->
x + y`. 
*)