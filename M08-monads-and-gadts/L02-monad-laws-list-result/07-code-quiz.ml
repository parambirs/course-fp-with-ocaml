module type MONAD = sig
  type 'a t   (* e.g. 'a option, 'a list, etc. *)

  val return : 'a -> 'a t
  val bind : 'a t -> ('a -> 'b t) -> 'b t
end

module List_monad : MONAD with type 'a t = 'a list =
struct
  type 'a t = 'a list

  let return x = [ x ]
  let bind xs f = List.concat_map f xs
end

let ( let* ) xs f = List.concat_map f xs

(* 
Use the list monad to write `divisors_of_each : int list -> int list` that 
returns every pair of integers whose product is in the input list, reported as 
`a * b` to confirm. (For input [6], valid pairs include `(1, 6), (2, 3), (3, 2), 
(6, 1)`.)
*)

let divisors_of_each xs =
  let divisor_pairs n =
    let* x = List.init n succ in
    let* y = List.init n succ in
    if x * y = n then [ x * y ] else []
  in
  let* x = xs in
  divisor_pairs x
  
(* reference solution *)
let divisors_of_each xs =
  let* n = xs in
  let* a = List.init n (fun i -> i + 1) in
  let* b = List.init n (fun i -> i + 1) in
  if a * b = n then [a * b] else []
