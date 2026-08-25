(* 
Our `map` from earlier is not tail-recursive:
*)
let rec map f = function
	| [] -> []
	| h :: t -> f h :: map f t

(* 
`f h :: map f t` does work *after* the recursive call (the cons). Hand-written
like this, very long lists (millions of elements) overflow the stack.

On modern OCaml (5.1+), `List.map` keeps the natural cons-onto-the-recursive-call
definition, but the compiler recognises that shape and turns it into a loop; the
technique is called *tail recursion modulo cons* (TMC), and it makes `List.map`
stack-safe even on very long lists.

On older OCaml, `List.map` really could overflow, and the standard workaround was
`List.rev (List.rev_map f xs)`: `List.rev_map` is tail-recursive but builds the
result reversed, so you reverse it back, paying a second pass.

The bigger point is that *higher-order functions hide these tradeoffs from the
caller*. You write `List.map f xs` and stop thinking about it; the library (and
compiler) authors did the worrying about stack safety once, so every caller
benefits.
*)

(* 
One might think the fix is to introduce an accumulator and recurse tail-fashion:
*)
let rec map_bad f acc = function
	| [] -> acc
	| h :: t -> map_bad f (acc @ [ f h ]) t
(*  
This is tail-recursive but it is awful. The expression `acc @ [f h]` is a list
append, which walks the entire `acc` to find its end. So each recursive step
does linear work, and there are `n` steps: total `O(n^2)`.
*)

(* 
The cleaner fix is to *cons onto the accumulator* (which is constant time), 
accepting that the accumulator will end up reversed, and reverse it at the end:
*)
let map f xs =
	let rec go acc = function
		| [] -> List.rev acc
		| x :: rest -> go (f x :: acc) rest
	in
	go [] xs
(*=> val map : ('a -> 'b) -> 'a list -> 'b list = <fun> *)

(* 
Two passes through the list (the fold-style traversal, then the reverse), but
each pass is linear and tail-recursive. Total: still `O(n)` time, `O(1)` stack.
*)

let _ = map (fun x -> x * x) [ 1; 2; 3; 4 ]
(*=> - : int list = [1; 4; 9; 16] *)

(* 
`List.rev` is itself a small tail-recursive function with the same accumulator-
and-cons shape as our tail-recursive `map`:
*)
let rev xs =
	let rec go acc = function
		| [] -> acc
		| x :: rest -> go (x :: acc) rest
	in
	go [] xs
(*=> val rev : 'a list -> 'a list = <fun> *)

let _ = rev [ 1; 2; 3 ]
(*=> - : int list = [3; 2; 1] *)
