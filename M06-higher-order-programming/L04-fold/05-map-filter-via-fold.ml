(* 
Implementing `map` and `filter` via fold
*)
let map_via_fold f xs =
  List.fold_right (fun x acc -> f x :: acc) xs []
(*=> val map_via_fold : ('a -> 'b) -> 'a list -> 'b list = <fun> *)

let _ = map_via_fold (fun n -> n * n) [ 1; 2; 3 ]
(*=> - : int list = [1; 4; 9] *)

(* 
Tail-recursive variant: `fold_left` + `rev`
*)
let map_via_fold_left f xs =
  List.rev (List.fold_left (fun acc x -> f x :: acc) [] xs)
(*=> val map_via_fold_left : ('a -> 'b) -> 'a list -> 'b list = <fun> *)

let _ = map_via_fold_left (fun n -> n * n) [ 1; 2; 3 ]
(*=> - : int list = [1; 4; 9] *)

(* 
- `fold_left` walks left-to-right and cons-prepends each result, so the accumulator
ends up _reversed_. A final `List.rev` puts it back in order.
- Two passes, but each is tail-recursive: constant stack.
*)

(* 
For `filter`:
*)
let filter_via_fold p xs =
  List.fold_right 
    (fun x acc -> if p x then x :: acc else acc)
    xs []
(*=> val filter_via_fold : ('a -> bool) -> 'a list -> 'a list = <fun> *)

let _ = filter_via_fold (fun n -> n > 2) [ 1; 2; 3; 4 ]
(*=> - : int list = [3; 4] *)
