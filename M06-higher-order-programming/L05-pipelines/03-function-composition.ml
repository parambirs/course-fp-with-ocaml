(* 
Function composition: build a new function that _combines_ two existing functions.

OCaml's standard library does not give this composition a built-in operator 
(some projects define `(>>)` or `(<<)`).

The order of arguments to `compose` mirrors mathematical notation: `compose f g`
is _f composed with g_, written `f . g`, which means "do `g` first, then `f`"
*)
let compose f g = fun x -> f (g x)
(*=> val compose : ('b -> 'c) -> ('a -> 'b) -> 'a -> 'c = <fun> *)

let square_then_inc =
  compose (fun x -> x + 1) (fun x -> x * x)
(*=> val square_then_inc : int -> int = <fun> *)

let _ = square_then_inc 4
(*=> - : int = 17 *)

let compose' f g x = x |> g |> f
(*=> val compose' : ('a -> 'b) -> ('c -> 'a) -> 'c -> 'b = <fun> *)

(* 
Some projects define composition as a left-to-right operator (`(>>)`), in which
case `f >> g` means "do `f` first, then `g`". That matches the natural reading
direction but reverses the mathematical convention.

Neither convention is universally right; when you encounter a project, find out
which one is in use and stick with it.
*)
