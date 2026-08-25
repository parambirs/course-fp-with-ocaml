(* 
For your own data types, you can define `map` yourself.
*)
type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

let rec map_tree f = function
	| Leaf -> Leaf
	| Node (l, v, r) -> Node (map_tree f l, f v, map_tree f r)
(*=> val map_tree : ('a -> 'b) -> 'a tree -> 'b tree = <fun> *)

let _ =
  map_tree
    (fun x -> x * 10)
    (Node (Node (Leaf, 1, Leaf), 2, Node (Leaf, 3, Leaf)))    
(*=> - : int tree = Node (Node (Leaf, 10, Leaf), 20, Node (Leaf, 30, Leaf)) *)
