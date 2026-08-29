(* 
- `for_all p xs` is `true` if every element satisfies `p`
- `exists p xs` is `true` if at least one does
*)
let for_all p xs =
  List.fold_left (fun acc x -> acc && p x) true xs
(*=> val for_all : ('a -> bool) -> 'a list -> bool = <fun> *)

let exists p xs =
  List.fold_left (fun acc x -> acc || p x) false xs
(*=> val exists : ('a -> bool) -> 'a list -> bool = <fun> *)

let _ = for_all (fun n -> n > 0) [ 1; 2; 3 ]
(*=> - : bool = true *)

let _ = for_all (fun n -> n > 0) [ 1; -2; 3 ]
(*=> - : bool = false *)

let _ = exists (fun n -> n < 0) [ 1; 2; 3 ]
(*=> - : bool = false *)

let _ = exists (fun n -> n < 0) [ 1; -2; 3 ]
(*=> - : bool = true *)

(* 
These don't short-circuit: fold visits every element.
The standard library's `List.for_all`/`List.exists` do short-circuit; prefer
those for long lists with early failure.
*)
