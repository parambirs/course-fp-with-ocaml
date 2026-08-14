type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

(* 
Two constructors : `Leaf` (the empty tree) and `Node` (a left subtree, a value,
and a right subtree). The recursive references appear *twice* in `Node`, which
is why trees can branch.
*)
let example =
	Node
		( Node (Leaf, 1, Leaf),
			2,
			Node (Leaf, 3, Node (Leaf, 4, Leaf)))
(* 
     2
     / \
    1   3
         \
          4
*)

(* 
A list is, in a sense, a *unary* tree: each cons cell has a value and *one*
successor (the tail). A binary tree has each node with *two* successors. You
can generalise further: ternary trees, `n`-ary trees, even trees with an 
unbounded number of children (called _rose trees_)
*)
