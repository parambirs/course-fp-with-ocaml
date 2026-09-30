(* 
The motivating example: a parallel gensym race

A sequential `gensym` is a one-liner: hold a counter in a `ref`, increment on
every call, format the result.
*)
let gensym =
  let count = ref 0 in
  fun prefix ->
    count := !count + 1;
    prefix ^ "_" ^ string_of_int !count
(*=> val gensym : string -> string = <fun> *)

let _ = gensym "x"
(*=> - : string = "x_1" *)

let _ = gensym "y"
(*=> - : string = "y_2" *)

(* 
Now move to two domains. Each domain calls `gensym` concurrently in a hot loop.
All four ingredients for a data race are present:
1. two domains running in parallel,
2. a shared memory location: the `count` ref,
3. both domains write: each call does `count := !count + 1`,
4. nothing orders the accesses: no join, no lock, no atomic; `count` is a plain `ref`.

The runtime behaviour: lost updates, duplicate symbols, occasional crashes if
the runtime is unlucky. 
*)

[@@@alert "-do_not_spawn_domains"]
[@@@alert "-unsafe_multidomain"]
let d1 = Domain.spawn (fun () -> for _ = 1 to 1_000 do ignore (gensym "x") done)
let d2 = Domain.spawn (fun () -> for _ = 1 to 1_000 do ignore (gensym "y") done)
let () = Domain.join d1; Domain.join d2
