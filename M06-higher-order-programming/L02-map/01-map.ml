(* 
`map`: transform every element

`map` takes a function `f` and a list `xs`, and produces a new list where every
element is `f` applied to the corresponding element of `xs`. Its type signature,
`('a -> 'b) -> 'a list -> 'b list`, says the same thing in formal language: give
me a function from `'a` to `'b`, give me a list of `'a`s, and I will give you a
list of `'b`s with the same length and order. 

It is by some distance the most-used higher order function in everyday OCaml. 
*)

(* 
Deriving `map` from scratch.

Suppose we want two list functions:
*)
let rec double_each = function
	| [] -> []
	| h :: t -> (h * 2) :: double_each t
(*=> val double_each : int list -> int list = <fun> *)

let rec string_lengths = function
	| [] -> []
	| h :: t -> String.length h :: string_lengths t
(*=> val string_lengths : string list -> int list = <fun> *)

let _ = double_each [ 1; 2; 3 ]
(*=> - : int list = [2; 4; 6] *)

let _ = string_lengths [ "hi"; "world" ]
(*=> - : int list = [2; 5] *)

(* 
The two functions share a skeleton: dispatch on the list, return `[]` on `[]`, 
and on a cons, compute a fresh head and cons it onto the recursive call. The
only thing that differs is *what each function does to the head*. Pull that out
as a parameter `f`:
*)
let rec map f = function
	| [] -> []
	| h :: t -> f h :: map f t
(*=> val map : ('a -> 'b) -> 'a list -> 'b list = <fun> *)

let _ = map (fun x -> x * 2) [ 1; 2; 3 ]
(*=> - : int list = [2; 4; 6] *)

let _ = map String.length [ "hi"; "world" ]
(*=> - : int list = [2; 5] *)

(* 
The original `double_each` and `string_lengths` collapse into one-liners on
top of `map`:
*)
let double_each = map (fun x -> x * 2)
(*=> val double_each : int list -> int list = <fun> *)

let string_lengths = map String.length
(*=> val string_lengths : string list -> int list = <fun> *)

(* 
Each is a *partial application* of `map`: we have supplied the function argument
and left the list argument unbound. The result of each partial application is a
function that, given a list of the right element type, returns the transformed
list.
*)

(* 
The OCaml standard library calls this function `List.map`.
*)
