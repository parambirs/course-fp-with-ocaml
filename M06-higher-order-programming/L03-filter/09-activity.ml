(* 
Write `unique : 'a list -> 'a list` that removes duplicate elements, keeping each 
value's _first occurrence_. The output should preserve the order in which elements 
first appear in the input.

Hint: use the helper function `List.mem : 'a -> 'a list -> bool` which checks if 
an element is in a list.
*)
let unique xs =
  let rec go rest acc = 
    match rest with
    | [] -> List.rev acc
    | h :: t -> if List.mem h acc then go t acc else go t (h :: acc)
  in
  go xs []
(*=> val unique : 'a list -> 'a list = <fun> *)

let _ = unique [ 1; 2; 1; 3; 2; 4; 1 ]
(*=> - : int list = [1; 2; 3; 4] *)

let _ = unique [ "a"; "b"; "a"; "c"; "b" ]
(*=> - : string list = ["a"; "b"; "c"] *)

(* 
`List.mem` is `O(n)` per call: overall `O(n^2)`.
Fine for short lists; use a `Set` for big lists.
*)
