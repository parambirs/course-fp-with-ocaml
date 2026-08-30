(* 
Write a function

    run_length_encode : 'a list -> ('a * int) list

that compresses each run of equal adjacent elements into a single (element, count) 
pair. For example,

    run_length_encode [1; 1; 1; 2; 3; 3] = [(1, 3); (2, 1); (3, 2)]

Implement `run_length_encode` with a single `List.fold_right`.
*)
let run_length_encode xs =
  List.fold_right 
    (fun c acc -> 
      match acc with
      | (ch, n) :: rest when c = ch -> (ch, n + 1) :: rest
      | _ -> (c, 1) :: acc)
    xs []
(*=> val run_length_encode : 'a list -> ('a * int) list = <fun> *)

let _ = run_length_encode [1; 1; 1; 2; 3; 3]
(*=> - : (int * int) list = [(1, 3); (2, 1); (3, 2)] *)
