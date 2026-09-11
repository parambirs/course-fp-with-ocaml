(* 
The `ref` version of gensym is shorter:
*)
let counter = ref 1

let gensym_ref prefix =
  let n = !counter in
  counter := n + 1;
  prefix ^ "_" ^ string_of_int n
(*=> val gensym_ref : string -> string = <fun> *)

(*   
Two lines, easy to write. But:
- Not pure: calling twice gives different answers; equational reasoning is gone
  for any function touching `counter`.
- Tests cannot reset without poking the implementation
- Parallel code races on the cell.
*)

(* 
The "tests cannot reset" point is worth seeing concretely. Take two tests, one
that increments once and one that increments twice, each meant to start from `0`.
In the state monad
*)