(* 
Write a function

    remove_stutter : 'a list -> 'a list

that removes _stuttering_ (consecutive runs of the same element collapsed to one). 
For example,

    remove_stutter [1; 2; 2; 3; 1; 1; 1; 4; 4; 2; 2] = [1; 2; 3; 1; 4; 2]

The output keeps the first element of each run and drops the rest of that run. 
Note this is not the same as removing all duplicates: the `1` near the end stays 
because it is not adjacent to the earlier 1s. (The option type may come in handy 
as the running "previous element seen.")
*)
let rec remove_stutter l =
  match l with
  | [] -> []
  | x :: rest ->
      let cleaned = remove_stutter rest in
      match cleaned with
      | [] -> [x]
      | y :: ys -> 
          if x = y then x :: ys
          else x :: cleaned
(*=> val remove_stutter : 'a list -> 'a list = <fun> *)

let _ = remove_stutter [1; 2; 2; 3; 1; 1; 1; 4; 4; 2; 2]
(*=> - : int list = [1; 2; 3; 1; 4; 2] *)

let remove_stutter l =
  List.fold_right 
    (fun x acc -> 
        match acc with
        | [] -> [x]
        | y :: ys -> if x = y then x :: ys else x :: acc) 
    l []
(*=> val remove_stutter : 'a list -> 'a list = <fun> *)

let _ = remove_stutter [1; 2; 2; 3; 1; 1; 1; 4; 4; 2; 2]
(*=> - : int list = [1; 2; 3; 1; 4; 2] *)