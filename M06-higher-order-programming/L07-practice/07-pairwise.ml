(* 
Write a function

  pairwise : 'a list -> ('a * 'a) list

that pairs each element with its immediate successor. For example, 
`pairwise [1; 2; 3; 4] = [(1, 2); (2, 3); (3, 4)]`. Lists with fewer than two 
elements have no adjacent pairs: return [].
*)
let rec pairwise l =
  match l with
  | [] | [_] -> []
  | [ x; y ] -> [ (x, y) ]
  | x :: (y :: _:: _ as rest) -> (x, y) :: pairwise rest
(*=> val pairwise : 'a list -> ('a * 'a) list = <fun> *)

let _ = pairwise [1; 2; 3; 4]
(*=> - : (int * int) list = [(1, 2); (2, 3); (3, 4)] *)

(* reference solution *)
let rec pairwise l =
  match l with
  | x :: (y :: _ as rest) -> (x, y) :: pairwise rest
  | _ -> []
