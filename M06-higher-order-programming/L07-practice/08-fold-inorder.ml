(* 
Given a binary tree

    type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

write a function

    fold_inorder : ('a -> 'b -> 'a) -> 'a -> 'b tree -> 'a

that performs an in-order fold over the tree: visit the left subtree, then the 
root, then the right subtree, threading the accumulator through. For example,

    fold_inorder (fun acc x -> acc @ [x]) []
      (Node (Node (Leaf, 1, Leaf), 2, Node (Leaf, 3, Leaf)))
      = [1; 2; 3]
*)
type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

let rec fold_inorder f acc t =
  match t with
  | Leaf -> acc
  | Node (l, v, r) ->
      let acc = fold_inorder f acc l in
      let acc = f acc v in
      fold_inorder f acc r
(*=> val fold_inorder : ('a -> 'b -> 'a) -> 'a -> 'b tree -> 'a = <fun> *)

let _ =
  fold_inorder (fun acc x -> acc @ [x]) []
      (Node (Node (Leaf, 1, Leaf), 2, Node (Leaf, 3, Leaf)))
(*=> - : int list = [1; 2; 3] *)
