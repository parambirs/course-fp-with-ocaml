(* 
Write `maximum : 'a list -> 'a option` returning the largest element of a list, 
or `None` if empty. Use `List.fold_left`.
*)
let maximum xs =
  List.fold_left
    (fun acc x -> 
      match acc with
      | None -> Some x
      | Some y -> Some (max y x))
    None xs
(*=> val maximum : 'a list -> 'a option = <fun> *)

let _ = maximum [ 3; 7; 1; 9; 5 ]
(*=> - : int option = Some 9 *)

let _ = maximum ([] : int list)
(*=> - : int option = None *)

let _ = maximum ([])  (* this also works in top-level *)
(*=> - : 'a option = None *)
