(* 
The left-hand side of a `let` is also a pattern. So you can destructure a tuple
in a `let` binding directly.
*)

let x, y = (3, 4)
(*=> 
val x : int = 3
val y : int = 4 *)

let _ = x + y
(*=> - : int = 7 *)

(* 
Function parameters are also patterns, and _any_ pattern OCaml can write fits
there. Four shapes you will see constantly:
*)
type point = { x : int; y : int }

let f () = "called"			(* unit pattern *)
(*=> val f : unit -> string = <fun> *)

let g (a, b) = a + b 		(* tuple pattern *)
(*=> val g : int * int -> int = <fun> *)

let h { x; y} = x + y 	(* record pattern *)
(*=> val h : point -> int = <fun> *)

(* 
You can write the destructure separately if you prefer. The pattern-in-parameter
form is just shorter; both desugar to roughly the same code.
*)
let g p =
	let a, b = p in
	a + b
(*=> val g : int * int -> int = <fun> *)

(* 
The variant case is similar but comes with a caveat:
*)
let k (Some n) = n
(*=>
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: None

val k : 'a option -> 'a = <fun>  *)

(* 
The compiler warns that the pattern is *not exhaustive*: the argument might be
`None`, which the pattern does not cover. Calling `k None` raises a `Match_failure`
at runtime.
*)
