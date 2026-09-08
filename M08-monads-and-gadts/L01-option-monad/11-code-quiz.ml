(* 
Using the given `bind` and `safe_div`, write `div_chain : int -> int -> int -> 
int option` that computes `a / b / c`, returning None if either division is by 
zero.
*)
let bind opt f =
  match opt with None -> None | Some x -> f x

let safe_div a b = if b = 0 then None else Some (a / b)

let div_chain a b c = 
  bind (safe_div a b) @@ fun x ->
  bind (safe_div x c) @@ fun res ->
  Some res
(*=> val div_chain : int -> int -> int -> int option = <fun> *)

(* reference solution *)
let div_chain a b c =
  bind (safe_div a b) (fun ab ->
  safe_div ab c)
