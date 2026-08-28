(* 
`List.mem`
*)
let rec mem x = function
  | [] -> false
  | h :: t -> h = x || mem x t  (* `||` short-circuits: as soon as `h=x` is true, 
                                    the rest of the list is not traversed. *)
(*=> val mem : 'a -> 'a list -> bool = <fun> *)

let _ = mem 3 [ 1; 2; 3; 4 ]
(*=> - : bool = true *)

let _ = mem 5 [ 1; 2; 3; 4 ]
(*=> - : bool = false *)

(* 
`O(n)` per call (worst case: scan to the end)
*)
