(* 
`as` lets you destructure a value *and* keep a name for the whole thing.

Suppose we want to return the head of a list paired with the list's length.
Without `as`, you have to name the parameter and reach for it on the right:
*)
let head_and_full xs =
	match xs with
	| x :: _ -> Some (x, List.length xs)
	| [] -> None
(*=> val head_and_full : 'a list -> ('a * int) option = <fun> *)

let _ = head_and_full [ 10; 20; 30 ]
(*=> - : (int * int) option = Some (10, 3) *)

(* 
`as` is the cleanest way to write the above using `function`
*)
let head_and_full = function
	| x :: _ as xs -> Some (x, List.length xs)
	| [] -> None
(*=> val head_and_full : 'a list -> ('a * int) option = <fun> *)

(* 
The pattern `(x :: _) as xs` first destructures (`x` is the head); then `as xs`
names the *entire* matched list `xs`.
*)

let _ = head_and_full [ 10; 20; 30 ]
(*=> - : (int * int) option = Some (10, 3) *)
