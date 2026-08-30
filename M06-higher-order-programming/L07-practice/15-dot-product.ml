(* 
Write a function

    dot_product : int list -> int list -> int

that treats the two lists as vectors of equal length and returns the sum of the 
element-wise products. For example, `dot_product [1; 2; 3] [4; 5; 6] = 32` (that 
is `1*4 + 2*5 + 3*6`).

Write it as a _pipeline_: combine the two lists element-wise with List.map2 (the 
standard library's two-list `map`; it raises `Invalid_argument` on a length 
mismatch, which is fine here since the inputs are promised to have equal length), 
then pipe the products into a fold that sums them.

Implement `dot_product` with `List.map2` and a `|>` pipeline.
*)
let dot_product xs ys =
  List.map2 ( * ) xs ys
  |> List.fold_left (+) 0
(*=> val dot_product : int list -> int list -> int = <fun> *)

let _ = dot_product [1; 2; 3] [4; 5; 6]
(*=> - : int = 32 *)
