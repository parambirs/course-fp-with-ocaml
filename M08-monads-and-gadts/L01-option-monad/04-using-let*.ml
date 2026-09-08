let parse_int s = int_of_string_opt s
let double x = if x > max_int / 2 then None else Some (x * 2)
let small x = if x < 100 then Some x else None
let print_num x =
  print_endline (string_of_int x);
  Some ()

module Opt = struct
  let return x = Some x

  let bind opt f =
    match opt with None -> None | Some x -> f x

  let ( let* ) = bind
end

(* 
Using `let*`
*)
open Opt  (* Opt's let* and return are now in scope *)

(* 
let demo s =
  bind (parse_int s) @@ fun x ->
  bind (double x) @@ fun y ->
  bind (small y) @@ fun z -> 
  print_num z 
*)

let demo s =
  let* x = parse_int s in
  let* y = double x in
  let* z = small y in
  print_num z
(*=> val demo : string -> unit option = <fun> *)

let _ = demo "5"
(*=> 
10
- : unit option = Some () *)

let _ = demo "frog"
(*=> - : unit option = None *)

let _ = demo "200"
(*=> - : unit option = None *)

(* 
The compiled code is identical to the nested `match` and explicit-`bind` forms:
`let*` is purely syntactic sugar that elaborates back to `bind`. A reader learns
to read `let*` as "this might fail, and if it does, give up"; each `let*` line
names the _successful_ result, and the short-circuit on failure is implicit.
*)
