(* 
Write `count_leaves : 'a tree -> int` that returns the number of `Leaf` 
constructors in the tree. Pattern-match on the two constructors.
*)
type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

let rec count_leaves t =
	match t with
	| Leaf -> 1
	| Node (l, _, r) -> count_leaves l + count_leaves r

(* 
- Write `inorder : 'a tree -> 'a list`.
- Return the values in left-root-right order.
- Two constructors, two clauses.
- The recursive case will call inorder on both subtrees
*)
let rec inorder t = 
	match t with
	| Leaf -> []
	| Node (l, v, r) -> inorder l @ (v :: inorder r)
(*=> val inorder : 'a tree -> 'a list = <fun> *)

let example =
	Node
		(Node (Leaf, 1, Leaf),
		2,
		Node (Leaf, 3, Node (Leaf, 4, Leaf)))

let _ = inorder example;;
(*=> - : int list = [1; 2; 3; 4] *)

let _ = inorder Leaf
(*=> - : 'a list = [] *)
