(* 
The fold pattern generalises directly to any recursive data type.
*)

(*
A binary tree:
*)
type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

(* 
Three natural orderings: in-order, pre-order, post-order: the only thing that
changes is _where_ the visit `f acc v` sits relative to the two recursive calls.
In-order: between the children. 
Pre-order: before.
Post-order: after.
*)
let rec fold_inorder f acc = function
  | Leaf -> acc
  | Node (l, v, r) ->   (* visit left subtree, then the root, then right subtree *)
      let acc = fold_inorder f acc l in
      let acc = f acc v in
      fold_inorder f acc r
(*=> val fold_inorder : ('a -> 'b -> 'a) -> 'a -> 'b tree -> 'a = <fun> *)
(* 
On a BST, this gives elements in **sorted order**.
*)

let rec fold_preorder f acc = function
  | Leaf -> acc
  | Node (l, v, r) ->   (* root first, then left subtree, then right subtree *)
      let acc = f acc v in
      let acc = fold_preorder f acc l in 
      fold_preorder f acc r
(*=> val fold_preorder : ('a -> 'b -> 'a) -> 'a -> 'b tree -> 'a = <fun> *)
(* 
Use for e.g. building/cloning/serialising a tree
*)

let rec fold_postorder f acc = function
  | Leaf -> acc
  | Node (l, v, r) ->   (* left subtree, right subtree, then the root *)
      let acc = fold_postorder f acc l in
      let acc = fold_postorder f acc r in
      f acc v
(*=> val fold_postorder : ('a -> 'b -> 'a) -> 'a -> 'b tree -> 'a = <fun> *)
(* 
Use when each node's work depends on its children being done first (e.g.
evaluating an expression tree).
*)

(* 
       4
      / \
     2   6
    / \ / \
   1  3 5  7
*)
let t =
  Node
    ( Node (Node (Leaf, 1, Leaf), 2, Node (Leaf, 3, Leaf)),
      4,
      Node (Node (Leaf, 5, Leaf), 6, Node (Leaf, 7, Leaf))
    )

let collect = fun acc x -> acc @ [ x ]
(*=> val collect : 'a list -> 'a -> 'a list = <fun> *)

let _ = fold_inorder collect [] t
(*=> - : int list = [1; 2; 3; 4; 5; 6; 7] *)

let _ = fold_preorder collect [] t
(*=> - : int list = [4; 2; 1; 3; 6; 5; 7] *)

let _ = fold_postorder collect [] t
(*=> - : int list = [1; 3; 2; 5; 7; 6; 4] *)
