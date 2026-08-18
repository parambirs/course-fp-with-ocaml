(* 
type 'a list =
	| []
	| (::) of 'a * 'a list

Two constructors, so two patterns:
	| [] 			-> (* empty list *)
	| h :: t 	-> (* head h, tail t *)
*)

(* 
`length`: count the elements
*)
let rec length l =
	match l with
	| [] -> 0
	| _ :: t -> 1 + length t
(*=> val length : 'a list -> int = <fun> *)

let _ = length [ 10; 20; 30 ]
(*=> - : int = 3 *)

let _ = length []
(*=> - : int = 0 *)

(* 
`sum`: total an integer list
*)
let rec sum l =
	match l with
	| [] -> 0
	| h :: t -> h + sum t
(*=> val sum : int list -> int = <fun> *)

let _ = sum [ 10; 20; 30 ]
(*=> - : int = 60 *)

let _ = sum []
(*=> - : int = 0 *)

(* 
Safe `head` and `tail` with `option`.

The built-in `List.hd` and `List.tl` raise an exception when the list is empty.
We can return an `option` instead, matching the slogan: *make illegal states
unrepresentable*.
*)
let head_opt l =
	match l with
	| [] -> None
	| h :: _ -> Some h
(*=> val head_opt : 'a list -> 'a option = <fun> *)

let tail_opt l =
	match l with
	| [] -> None
	| _ :: t -> Some t
(*=> val tail_opt : 'a list -> 'a list option = <fun> *)

let _ = head_opt [ 10; 20; 30 ]
(*=> - : int option = Some 10 *)

let _ = tail_opt [ 10; 20; 30 ]
(*=> - : int list option = Some [20; 30] *)

let _ = head_opt []
(*=> - : 'a option = None *)

let _ = tail_opt []
(*=> - : 'a list option = None *)

(* 
`append`: glue two lists together

`append` takes two lists and returns a single list with the first followed by the
second. The OCaml built-in is the `@` operator. 
*)
let rec append l1 l2 =
	match l1 with 
	| [] -> l2
	| h :: t -> h :: append t l2
(*=> val append : 'a list -> 'a list -> 'a list = <fun> *)

let _ = append [ 1; 2; 3 ] [ 4; 5; 6 ]
(*=> - : int list = [1; 2; 3; 4; 5; 6] *)

let _ = append [] [ 4; 5; 6 ]
(*=> - : int list = [4; 5; 6] *)

let _ = append [ 1; 2; 3 ] []
(*=> - : int list = [1; 2; 3] *)

(* 
Structural recursion as a discipline: Look back at the four functions. They all
have the same skeleton:

	match l with
	| [] 		 -> <base answer>
	| h :: t -> <combine h with recursive call on t>

This is _structural recursion_: the function's structure mirrors the type's. 
There is one clause per constructor; the recursive call is on a _strictly smaller_
sub-value (the tail). The recursion is guaranteed to terminate because every
non-empty list is one cons shorter than the original.
*)
