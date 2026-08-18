(* 
A binary tree is `Leaf | Node (l, v, r)`
*)
type 'a tree = 
	| Leaf 
	| Node of 'a tree * 'a * 'a tree

let example =
	Node
		(Node (Leaf, 1, Leaf),
		2,
		Node (Leaf, 3, Node (Leaf, 4, Leaf)))

(* 
Two constructors, so two patterns. `Leaf` matches the empty tree. `Node (l, v, r)`
matches an internal node, binding the left subtree, the value, and the right
subtree. The same recipe as lists, with the difference that the recursive
constructor holds *two* recursive references instead of one.
*)

(* 
`size`: count the values in a tree
*)
let rec size t =
	match t with
	| Leaf -> 0
	| Node (l, _, r) -> 1 + size l + size r
(*=> val size : 'a tree -> int = <fun> *)

let _ = size example
(*=> - : int = 4 *)

let _ = size Leaf
(*=> - : int = 0 *)


(* 
`depth`: longest path from root to a leaf.

`depth` measures the height of the tree. 

`Stdlib.max` returns the larger of two values.
*)
let rec depth t =
	match t with
	| Leaf -> 0
	| Node (l, _, r) -> 1 + max (depth l) (depth r)
(*=> val depth : 'a tree -> int = <fun> *)

let _ = depth example
(*=> - : int = 3 *)

let _ = depth Leaf
(*=> - : int = 0 *)


(* 
`mirror`: swap left and right at every node
*)
let rec mirror t =
		match t with
		| Leaf -> Leaf
		| Node (l, v, r) -> Node (mirror r, v, mirror l)
(*=> val mirror : 'a tree -> 'a tree = <fun> *)

let _ = mirror (Node (Node (Leaf, 1, Leaf), 2, Leaf))
(*=> - : int tree = Node (Leaf, 2, Node (Leaf, 1, Leaf)) *)

let _ = mirror Leaf
(*=> - : 'a tree = Leaf *)
