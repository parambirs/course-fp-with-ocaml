(* 
Part 2: the higher-order toolkit

You should reach for `List.map`, `List.filter`, `List.fold_left`/`List.fold_right`,
function composition, and the pipeline operator `|>`.
*)

(* 
Write a function

    partition : ('a -> bool) -> 'a list -> 'a list * 'a list

that splits a list into two: the elements satisfying the predicate (in original 
order) and the elements failing it (in original order). For example, 
`partition (fun x -> x mod 2 = 0) [1; 2; 3; 4; 5; 6] = ([2; 4; 6], [1; 3; 5])`.

The standard library has `List.partition`; write your own with a single 
`List.fold_right`. (The accumulator is a pair of lists.)
*)
let partition p xs =
  List.fold_right 
    (fun x (pass, fail) -> 
      if p x then (x :: pass, fail)
      else (pass, x :: fail)) 
    xs ([],[])
(*=> val partition : ('a -> bool) -> 'a list -> 'a list * 'a list = <fun> *)

let _ = partition (fun x -> x mod 2 = 0) [1; 2; 3; 4; 5; 6]
(*=> - : int list * int list = ([2; 4; 6], [1; 3; 5]) *)
