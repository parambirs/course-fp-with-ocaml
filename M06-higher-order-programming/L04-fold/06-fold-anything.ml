(* 
When Google needed ordinary engineers to process web-scale data across thousands
of machines, the abstraction they reached for was MapReduce (2004), named outright
after `map` and `reduce` (`reduce` being `fold`): map a function over the shards,
then fold the partial results into one answer. 

Fold also generalises to anything recursive. Trees are the next most-common
example:
*)
type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

let rec fold_tree f acc = function
  | Leaf -> acc
  | Node (l, v, r) ->
      let acc = fold_tree f acc l in
      let acc = f acc v in
      fold_tree f acc r
(*=> val fold_tree : ('a -> 'b -> 'a) -> 'a -> 'b tree -> 'a = <fun> *)

let _ = 
  fold_tree (+) 0
    (Node (Node (Leaf, 1, Leaf), 2, Node (Leaf, 3, Leaf)))
(*=> - : int = 6 *)

(* 
- An in-order tree fold
- Accumulator visits left subtree, then root, then right subtree
- Once internalized, fold applies to any shape: trees, expressions, records-of-lists.
*)

(* 
The general technique: for any recursive data type, write a fold that takes one
function argument per constructor (or per place the type recursively occurs), and
at each constructor pass the appropriate combining function.

This pattern generalises beyond trees to any algebraic data type, and it is the
entry point to the abstract idea of a *catamorphism* (a fancy name for "generalized
fold") that appears in category theory.
*)
