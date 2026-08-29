(* 
Express two functions using only `List.fold_left`:

- `count_evens : int list -> int` returns the number of even integers in the list.
- `max_or_default : int list -> int -> int` returns the maximum element of the 
  list, or the default if the list is empty.
*)
let count_evens xs = 
  List.fold_left (fun acc x -> if x mod 2 = 0 then acc + 1 else acc) 0 xs
(*=> val count_evens : int list -> int = <fun> *)

let max_or_default xs d =
  List.fold_left (fun acc x -> if x > acc then x else acc) d xs
(*=> val max_or_default : 'a list -> 'a -> 'a = <fun> *)

(* reference solution *)
let max_or_default xs d = List.fold_left max d xs
(*=> val max_or_default : 'a list -> 'a -> 'a = <fun> *)

let _ = count_evens [ 1; 2; 3; 4; 5; 6 ]
(*=> - : int = 3 *)

let _ = max_or_default [ 3; 7; 1; 5 ] 0
(*=> - : int = 7 *)

let _ = max_or_default [] 0
(*=> - : int = 0 *)

let _ = max_or_default [ 3; 7; 1; 5 ] 17
(*=> - : int = 17 *)
