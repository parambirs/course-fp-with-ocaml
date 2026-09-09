(* 
The list monad is about _many_ values. 

`'a list` has the right shape: 
  - `return x` is `[x]`
  - `bind` runs the continuation on _every_ element and flattens the results.
*)

(* 
The list monad: definition
*)
let return x = [ x ]
(*=> val return : 'a -> 'a list = <fun> *)
let bind xs f = List.concat_map f xs
(*=> val bind : 'a list -> ('a -> 'b list) -> 'b list = <fun> *)
let ( let* ) = bind
(*=> val ( let* ) : 'a list -> ('a -> 'b list) -> 'b list = <fun> *)

let _ = bind [ 1; 2; 3 ] (fun x -> [ x; x * 10 ])
(*=> - : int list = [1; 10; 2; 20; 3; 30] *)

let _ = return 7
(*=> - : int list = [7] *)

(* 
The list monad models _non-determinism_: a computation that may produce several
values, with the next step running on each one. `let*` becomes "for every value
in the previous step's output, do the next step"
*)

(*  
Non-determinism: a Cartesian product
*)
let pairs =
  let* x = [ 1; 2; 3 ] in
  let* y = [ "a"; "b" ] in
  [ (x, y) ]
(*=>
val pairs : (int * string) list =
  [(1, "a"); (1, "b"); (2, "a"); (2, "b"); (3, "a"); (3, "b")] *)

(* 
The same `let*` that meant "short-circuit on failure" for `option` now means
"consider every combination" for lists. 

Search problems fall out of this directly, using the empty list as a filter:
*)
let ordered_pairs =
  let* x = [ 1; 2; 3 ] in
  let* y = [ 1; 2; 3; 4 ] in
  if x < y then [ (x, y) ] else []
(*=>
val ordered_pairs : (int * int) list =
  [(1, 2); (1, 3); (1, 4); (2, 3); (2, 4); (3, 4)]  *)

(* 
`[]` at a step drops that branch (`concat_map` of [] adds nothing); a singleton
keeps it. "Filter via empty list" is how you write guards in the list monad.
*)
