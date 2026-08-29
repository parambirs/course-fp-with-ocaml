(* 
Pre/in/post are easy because they follow the tree's own recursive shape.

*Level-order* (or _breadth-first_) traversal is different: it visits all nodes
at depth 0, then all at depth 1, then 2, and so on. The recursive shape of the
tree does not give you that order for free, because each recursive call dives
straight to a child before visiting the sibling.

The standard trick is an explicit _queue_ of pending nodes.
*)

type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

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

let levelorder_fold f acc tree =
  let rec go acc = function
    | [] -> acc
    | Leaf :: rest -> go acc rest
    | Node (l, v, r) :: rest ->
        go (f acc v) (rest @ [ l; r ])
  in
  go acc [ tree ]
(*=> val levelorder_fold : ('a -> 'b -> 'a) -> 'a -> 'b tree -> 'a = <fun> *)

let collect = fun acc x -> acc @ [ x ]

let _ = 
  levelorder_fold collect [] t
(*=> - : int list = [4; 2; 6; 1; 3; 5; 7] *)

(* 
The inner function `go` takes a list-as-queue. At each step, take the head; if
it's a `Leaf`, drop it and continue; if it's a `Node`, visit `v` and append the
two children to the _back_ of the queue with `@ [ l; r ]`.

Appending to the back is what makes the traversal breadth-first: a node's 
children are queued behind all the nodes already pending at the current depth,
so the current level finishes before the next one starts.

`rest @ [ l; r ]` is `O(n)`; a real implementation uses a proper `Queue` (Module 7)
*)
