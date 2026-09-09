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

let ( let* ) = List_monad.bind

(* 
Use the **list monad**'s non-determinism to find every Pythagorean triple 
`a*a + b*b = c*c` with `a < b` and `a, b, c` each in `1..30` (the `a < b` is the 
standard convention, so each triple is listed once). Take each of `a`, `b`, `c` 
from `List.init 30 succ` with `let*`, reusing the `List_monad` from above, and 
use the empty-list guard to keep only the matching triples, as `(a, b, c)`.
*)

let pythagorean_triplets =
  let* a = List.init 30 succ in
  let* b = List.init 30 succ in
  let* c = List.init 30 succ in
  if a < b && (a*a + b*b = c*c) then [ (a, b, c) ] else []
(*=>
val pythagorean_triplets : (int * int * int) List_monad.t =
  [(3, 4, 5); (5, 12, 13); (6, 8, 10); (7, 24, 25); (8, 15, 17); (9, 12, 15);
   (10, 24, 26); (12, 16, 20); (15, 20, 25); (18, 24, 30); (20, 21, 29)]  *)

let _ = List.length pythagorean_triplets
(*=> - : int = 11 *)
