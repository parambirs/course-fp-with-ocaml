(* 
Write a function `safe_nth : 'a list -> int -> 'a option` that returns `Some x` 
if position `n` is in range, and `None` otherwise. The function should never 
raise an exception, even on negative indices or indices past the end. Hint: 
walk the list, decrementing the index; return `None` if the list runs out or the 
index is negative.
*)
let rec safe_nth xs n =
  match (xs, n) with
  | _, _ when n < 0 -> None
  | [], _ -> None
  | x :: _, 0 -> Some x
  | _ :: xs', _ -> safe_nth xs' (n - 1)

(* --- reference solution --- *)
let rec safe_nth xs n =
  if n < 0 then None
  else
    match xs with
    | [] -> None
    | x :: rest ->
        if n = 0 then Some x else safe_nth rest (n - 1)
