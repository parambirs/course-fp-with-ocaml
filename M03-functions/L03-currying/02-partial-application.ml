(* 
Once you accept that `add` is "a one-argument function returning a function", you
can apply it to one argument and stop.
*)

let add x y = x + y
(*=> val add : int -> int -> int = <fun> *)

let add5 = add 5
(*=> val add5 : int -> int = <fun> *)

(* 
`add5` is a function that adds 5 to its argument. The technical name for this
trick is _partial application_, and the underlying mechanism is currying.
*)

let _ = add5 3
(*=> - : int = 8 *)

(* 
It is sometimes useful to read partial application as _specialisation_: `add5` is
a _specialised_ version of `add` with one knob (`x`) permanently set to `5`. You
can specialise the same function in multiple ways, getting multiple specialised
functions. Each is a separate closure with its own captured `x`.
*)
let add1 = add 1
(*=> val add1 : int -> int = <fun> *)
let add100 = add 100
(*=> val add100 : int -> int = <fun> *)

(* 
The motivating use case for partial application is _passing a function to another
function_. Higher-order functions like `List.map` expect a function as their
first argument; partial application lets you build that function inline without
writing `fun x -> ...` for every little operation.
*)
let xs = [ 1; 2; 3; 4 ]
(*=> val xs : int list = [1; 2; 3; 4] *)
let xs_plus_10 =
	List.map (add 10) xs
(*=> val xs_plus_10 : int list = [11; 12; 13; 14] *)

(*
Without currying, you would write:
	let xs_plus_10 - List.map (fun x -> add 10 x) xs
which works but is noisier. 

You will see this idiom constantly in real OCaml code. Anywhere a higher-order
function expects a unary function, partial application of a binary function is
the shortest way to produce one. The Jane Street `Base` library, and the standard
library itself, are designed with this in mind: the function argument almost
always comes first, precisely so that callers can partial-apply.
*)
