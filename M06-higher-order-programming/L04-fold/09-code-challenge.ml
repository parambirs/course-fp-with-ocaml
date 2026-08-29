(* 
Express `List.length xs` using `List.fold_left`. Do not call `List.length` 
itself, and do not use a `let rec`.
*)
let my_length xs = List.fold_left (fun acc _ -> acc + 1) 0 xs
(*=> val my_length : 'a list -> int = <fun> *)

let _ = my_length [ 1; 2; 3; 4; 5 ]
(*=> - : int = 5 *)
