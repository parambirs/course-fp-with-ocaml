type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

(* a sample tree used by the tests below *)
let sample =
  Node
    ( Node (Leaf, 1, Leaf),
      2,
      Node (Leaf, 5, Node (Leaf, 3, Leaf)) )

(* 
Problem 8: `sum_tree`

Write a function

	sum_tree : int tree -> int

that adds up every value stored in the tree (`0` for an empty tree). For `sample` 
above, `sum_tree sample = 11`.
*)
let rec sum_tree t =
	match t with
	| Leaf -> 0
	| Node (l, v, r) -> v + sum_tree l + sum_tree r
(*=> val sum_tree : int tree -> int = <fun> *)

(* Reference solution: *)
let rec sum_tree t =
  match t with
  | Leaf -> 0
  | Node (l, v, r) -> sum_tree l + v + sum_tree r


(* 
Problem 9: `tree_max`

Write a function

	tree_max : int tree -> int option

that returns the largest value in the tree as `Some`, or `None` for an empty 
tree. For `sample`, `tree_max sample = Some 5`.
*)
let rec tree_max t =
	match t with
	| Leaf -> None
	| Node (l, v, r) -> 
			match tree_max l, tree_max r with
			| None, None -> Some v
			| None, Some x | Some x, None -> Some (max v x)
			| Some x, Some y -> Some (max v (max x y))
(*=> val tree_max : 'a tree -> 'a option = <fun> *)

let _ = tree_max sample
(*=> - : int option = Some 5 *)

(* Reference solution: *)
let rec tree_max t =
  match t with
  | Leaf -> None
  | Node (l, v, r) ->
      let best a b =
        match a, b with
        | None, o | o, None -> o
        | Some x, Some y -> Some (if x > y then x else y)
      in
      best (Some v) (best (tree_max l) (tree_max r))


(* 
Problem 10: `tree_contains`

Write a function

	tree_contains : 'a -> 'a tree -> bool

that returns `true` when the value appears anywhere in the tree. For `sample`, 
`tree_contains 5 sample = true` and `tree_contains 9 sample = false`.
*)      
let rec tree_contains x t =
	match t with
	| Leaf -> false
	| Node (l, v, r) -> v = x || (tree_contains x l) || (tree_contains x r)
(*=> val tree_contains : 'a -> 'a tree -> bool = <fun> *)

let _ = tree_contains 5 sample
(*=> - : bool = true *)

let _ = tree_contains 9 sample
(*=> - : bool = false *)

(* Reference solution *)
let rec tree_contains x t =
  match t with
  | Leaf -> false
  | Node (l, v, r) ->
      v = x || tree_contains x l || tree_contains x r
