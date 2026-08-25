(* 
Combining the operator-as-function trick with `map` gives some of the most
compact OCaml in the standard library:
*)
let _ = List.map ((+) 10) [ 1; 2; 3 ]
(*=> - : int list = [11; 12; 13] *)

let _ = List.map (( * ) 2) [ 1; 2; 3 ]
(*=> - : int list = [2; 4; 6] *)

