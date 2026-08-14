(* 
Two types can be mutually recursive. A small example: a "rose tree" or "n-ary 
tree", where each node has a value and an arbitrary number of children:
*)
type 'a forest = 'a rose_tree list
and 'a rose_tree = Rose of 'a * 'a forest
