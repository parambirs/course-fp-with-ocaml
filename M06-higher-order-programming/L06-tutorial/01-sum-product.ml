(* 
`sum` and `product`
*)
let sum xs = List.fold_left (+) 0 xs
(*=> val sum : int list -> int = <fun> *)

let _ = sum [ 1; 2; 3; 4; 5 ]
(*=> - : int = 15 *)

let product xs = List.fold_left ( * ) 1 xs
(*=> val product : int list -> int = <fun> *)

let _ = product [ 1; 2; 3; 4; 5 ]
(*=> - : int = 120 *)
