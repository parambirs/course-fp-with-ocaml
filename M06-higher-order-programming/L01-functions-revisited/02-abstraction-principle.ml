(* 
The slogan is *do not say the same thing twice*.

Suppose we have three functions, all of the same shape:
*)
let rec all_doubled = function
	| [] -> []
	| x :: rest -> (x * 2) :: all_doubled rest
(*=> val all_doubled : int list -> int list = <fun> *)

let rec all_squared = function
	| [] -> []
	| x :: rest -> (x * x) :: all_squared rest
(*=> val all_squared : int list -> int list = <fun> *)

let rec all_plus_one = function
	| [] -> []
	| x :: rest -> (x + 1) :: all_plus_one rest
(*=> val all_plus_one : int list -> int list = <fun> *)

(* 
Three functions; the same skeleton ("walk the list, do something to each element,
build the result"). The *only* difference is the "something" applied to each
element: `x * 2`, `x * x`, `x + 1`. Every other line of code is identical.

The trick to avoid repetition: pull the per-element computation up into a parameter.
We get one function that captures *the walk*, and pass in three different parameters
for *the work*:
*)
let rec map f = function
	| [] -> []
	| x :: rest -> f x :: map f rest
(*=> val map : ('a -> 'b) -> 'a list -> 'b list = <fun> *)

let _ = map (fun x -> x * 2) [ 1; 2; 3 ]
(*=> - : int list = [2; 4; 6] *)

let _ = map (fun x -> x * x) [ 1; 2; 3 ]
(*=> - : int list = [1; 4; 9] *)

let _ = map (fun x -> x + 1) [ 1; 2; 3 ]
(*=> - : int list = [2; 3; 4] *)

(* 
Factoring *the walk* out of *the work* gives you one general-purpose function
plus a small data-like description of what to do at each step. It is not just
an aesthetic gain: when you later need to optimise the walk (say, make it tail-
recursive), every client of the abstracted function benefits at once. 
*)
