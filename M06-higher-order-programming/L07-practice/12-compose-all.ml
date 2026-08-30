(* 
Write a function

    compose_all : ('a -> 'a) list -> 'a -> 'a

that composes a list of functions into one, applying them left-to-right. For 
example, `compose_all [f; g; h] x should compute `h (g (f x))`: `f` first, then 
`g`, then `h`. An empty list composes to the identity function. For example,

    compose_all [(fun x -> x + 1); (fun x -> x * 2); (fun x -> x - 3)] 10 = 19

(that is `((10 + 1) * 2) - 3)`.
*)
let compose_all fs = 
  List.fold_right (fun f acc -> f acc) (List.rev fs)

let _ = compose_all [(fun x -> x + 1); (fun x -> x * 2); (fun x -> x - 3)] 10
(*=> - : int = 19 *)

(* alternate solution *)
let compose_all fs n = 
    List.fold_left (fun acc f -> f acc) n fs


(* reference solution *)
let compose_all fs = 
    List.fold_left (fun acc f -> fun x -> f (acc x)) (fun x -> x) fs
    