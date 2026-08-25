(* 
Write `zip_with : ('a -> 'b -> 'c) -> 'a list -> 'b list -> 'c list` that pairs 
up two lists element-wise using the given function. Stop when the shorter list 
runs out.
*)
let rec zip_with f xs ys =
	match xs, ys with
	| x :: xs', y :: ys' -> f x y :: zip_with f xs' ys'
	| _, _ -> []
(* val zip_with : ('a -> 'b -> 'c) -> 'a list -> 'b list -> 'c list = <fun> *)

(* Reference solution: *)
let rec zip_with f xs ys =
  match (xs, ys) with
  | [], _ | _, [] -> []
  | x :: xr, y :: yr -> f x y :: zip_with f xr yr