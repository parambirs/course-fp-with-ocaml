(* 
Write `pair_max : int * int -> int` that returns the larger of the two components. 
*)
let pair_max p = 
	let e1 = fst p in
	let e2 = snd p in
	if e1 > e2 then e1 else e2
(*=> val pair_max : 'a * 'a -> 'a = <fun> *)

(* 
Given let p = (3, true, "hi"), predict:

- The type of p.
- The body of a function `first3 : 'a * 'b * 'c -> 'a` that returns the first component.

Write the function.
*)
let p = (3, true, "hi")
(*=> val p : int * bool * string = (3, true, "hi") *)

let first3 (x, _, _) = x
(*=> val first3 : 'a * 'b * 'c -> 'a = <fun> *)

let _ = first3 p
(* - : int = 3 *)

(* 
The function works on any triple, regardless of the types of the three components.
That is _parametric polymorphism_ at work: we did not constrain `'a`, `'b`, or
`'c`, so the function can be called on a triple of any types and will return 
whatever was in the first slot.
*)
