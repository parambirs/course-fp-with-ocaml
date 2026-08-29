(* 
`count` - count how many elements satisfy a predicate
*)
let count p xs =
  List.fold_left (fun acc x -> if p x then acc + 1 else acc) 0 xs
(*=> val count : ('a -> bool) -> 'a list -> int = <fun> *)

let _ = count (fun n -> n > 0) [ -1; 5; -3; 8; 0; 2 ]
(*=> - : int = 3 *)

(* 
Alternative: `List.length (List.filter p xs)`
Fold version is one pass, no intermediate list
*)
