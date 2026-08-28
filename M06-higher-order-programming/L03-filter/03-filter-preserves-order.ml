(* 
`filter` preserves relative order
*)
let _ = List.filter (fun x -> x > 3) [ 5; 1; 7; 2; 9; 3; 4 ]
(*=> - : int list = [5; 7; 9; 4] *)

(* 
Matters when filtering a sorted list or a log of timestamped events.
*)
