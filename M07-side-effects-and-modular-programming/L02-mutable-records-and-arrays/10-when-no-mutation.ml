(* 
When you do not want mutation

For most everyday list-shaped work, a `fold` or `map` is clearer than an 
array-and-loop.
*)
let sum_lst xs = List.fold_left (+) 0 xs
(*=> val sum_lst : int list -> int = <fun> *)

let sum_arr a =
  let s = ref 0 in
  Array.iter (fun x -> s := !s + x) a;
  !s
(*=> val sum_arr : int array -> int = <fun> *)

let _ = sum_lst [ 1; 2; 3; 4; 5 ]
(*=> - : int = 15 *)

let _ = sum_arr [| 1; 2; 3; 4; 5 |]
(*=> - : int = 15 *)

(* 
You could also write the second with `Array.fold_left (+) 0 a`, which is again
one line.
*)

(* 
The discipline is the same as for `ref`: reach for arrays when the algorithm
wants random-access mutation. If your algorithm is "walk the data and accumulate
a result", a fold is clearer.
*)
