(* 
Common confusion: people remember "fold_left = tail-recursive" and then are
surprised when `fold_left` produces a _reversed_ result where they wanted the
original order.
*)
let _ = List.fold_left (fun acc x -> x :: acc) [] [ 1; 2; 3 ]
(*=> - : int list = [3; 2; 1] *)

(* 
To keep original order, either use `fold_right` or `fold_left` + `List.rev`
*)
