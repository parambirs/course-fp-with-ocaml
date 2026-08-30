(* 
Write a function

    flat_map : ('a -> 'b list) -> 'a list -> 'b list

that applies `f` (which returns a list) to every element and concatenates the 
results. For example, 
    `flat_map (fun x -> [x; x * 10]) [1; 2; 3] = [1; 10; 2; 20; 3; 30]`.
*)
let flat_map f xs =
  List.fold_right (fun x acc -> (f x) @ acc) xs []
(*=> val flat_map : ('a -> 'b list) -> 'a list -> 'b list = <fun> *)

let _ = flat_map (fun x -> [x; x * 10]) [1; 2; 3]
(*=> - : int list = [1; 10; 2; 20; 3; 30] *)

(* another implementation *)
let flat_map f xs =
  List.concat (List.map f xs)

(* 
The standard library calls is `List.concat_map`.
*)
