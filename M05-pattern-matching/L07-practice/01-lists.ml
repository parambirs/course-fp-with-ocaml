(* 
Problem 1: `last`

Write a function

	last : 'a list -> 'a option

that returns the last element of a list as `Some x`, or `None` if the list is 
empty. For example, `last [1; 2; 3] = Some 3`.
*)
let rec last l = 
	match l with
	| [] -> None
	| [e] -> Some e
	| _ :: t -> last t
(*=> val last : 'a list -> 'a option = <fun> *)

let _ = last [ 1; 2; 3 ]
(*=> - : int option = Some 3 *)


(* 
Problem 2: `nth`

Write a function

	nth : 'a list -> int -> 'a option

that returns `Some` of the element at position `n` (counting from `0`), or `None` 
if `n` is out of range. For example, `nth [10; 20; 30] 1 = Some 20` and 
`nth [10; 20; 30] 5 = None`.
*)
let rec nth l n =
	match l, n with
	| _, _ when n < 0 -> None
	| [], _ -> None
	| (h :: _), 0 -> Some h
	| (_ :: t), _ -> nth t (n - 1)
(*=> val nth : 'a list -> int -> 'a option = <fun> *)

let _ = nth [10; 20; 30] 1
(*=> - : int option = Some 20 *)

let _ = nth [10; 20; 30] 5
(*=> - : int option = None *)

(* Reference solution: *)
let rec nth l n =
  match l with
  | [] -> None
  | x :: rest -> if n = 0 then Some x else nth rest (n - 1)


(* 
Problem 3: `count_occurrences`

Write a function

	count_occurrences : 'a -> 'a list -> int

that counts how many times a value appears in a list. For example, 
`count_occurrences 2 [1; 2; 2; 3; 2] = 3`.
*)
let rec count_occurrences x l =
	match l with
	| [] -> 0
	| h :: t -> 
			let sub = count_occurrences x t in
			if (h = x) then 1 + sub else sub
(*=> val count_occurrences : 'a -> 'a list -> int = <fun> *)

let _ = count_occurrences 2 [1; 2; 2; 3; 2]
(*=> - : int = 3 *)

(* Reference solution: *)
let rec count_occurrences x l =
  match l with
  | [] -> 0
  | y :: ys ->
      (if x = y then 1 else 0) + count_occurrences x ys


(* 
Problem 4: `take`

Write a function

	take : int -> 'a list -> 'a list

that returns the first `n` elements of a list (all of them if the list is 
shorter than `n`, and `[]` if `n <= 0`). For example, 
`take 2 [1; 2; 3; 4] = [1; 2]`.
 *)
let rec take n l =
	match l with
	| [] -> []
	| h :: t -> if n <= 0 then [] else h :: take (n-1) t
(*=> val take : int -> 'a list -> 'a list = <fun> *)

let _ = take 2 [1; 2; 3; 4]
(*=> - : int list = [1; 2] *)

(* Reference solution: *)
let rec take n l =
  match l with
  | [] -> []
  | _ when n <= 0 -> []
  | x :: rest -> x :: take (n - 1) rest


(* 
Problem 5: `drop`

Write the companion to `take`:

	drop : int -> 'a list -> 'a list

returning the list with its first `n` elements removed (the whole list if 
`n <= 0`, and `[]` if `n` exceeds the length). For example, 
`drop 2 [1; 2; 3; 4] = [3; 4]`.
 *)
let rec drop n l =
	match l with
	| [] -> []
	| _ when n <= 0 -> l
	| _ :: t -> drop (n - 1) t
(* val drop : int -> 'a list -> 'a list = <fun> *)

let _ = drop 2 [1; 2; 3; 4]
(*=> - : int list = [3; 4] *)

(* Reference solution: *)
let rec drop n l =
  match l with
  | [] -> []
  | _ when n <= 0 -> l
  | _ :: rest -> drop (n - 1) rest


(* 
Problem 6: `is_sorted`

Write a function

	is_sorted : int list -> bool

that returns `true` when a list is in non-decreasing order. The empty list and 
any one-element list count as sorted. For example, `is_sorted [1; 2; 2; 3] = true`
and `is_sorted [3; 1] = false`.
*)
let rec is_sorted l =
	match l with
	| [] | [_] -> true
	| x :: y :: rest -> if x > y then false else is_sorted (y::rest)
(*=> val is_sorted : 'a list -> bool = <fun> *)

let _ = is_sorted [1; 2; 2; 3]
(*=> - : bool = true *)

let _ = is_sorted [3; 1]
(*=> - : bool = false *)

(* Reference solution: *)
let rec is_sorted l =
  match l with
  | [] | [_] -> true
  | x :: (y :: _ as rest) -> x <= y && is_sorted rest


(* 
Problem 7: `merge`

Write a function

	merge : int list -> int list -> int list

that merges two already-sorted lists into one sorted list. For example, 
`merge [1; 3; 5] [2; 4] = [1; 2; 3; 4; 5]`. (This is the combining step of 
merge sort.)
*)
let rec merge xs ys =
	match (xs, ys) with
	| _, [] -> xs
	| [], _ -> ys
	| x :: xrest, y :: yrest -> 
								if x < y then x :: (merge xrest ys) 
								else y :: (merge xs yrest)
(*=> val merge : 'a list -> 'a list -> 'a list = <fun> *)

let _ = merge [1; 3; 5] [2; 4]
(*=> - : int list = [1; 2; 3; 4; 5] *)

(* Reference solution: *)
let rec merge xs ys =
  match xs, ys with
  | [], _ -> ys
  | _, [] -> xs
  | x :: xs', y :: ys' ->
      if x <= y then x :: merge xs' ys
      else y :: merge xs ys'
(* 
Using `<=` (not `<`) keeps equal elements in a stable order and handles duplicates.
*)
