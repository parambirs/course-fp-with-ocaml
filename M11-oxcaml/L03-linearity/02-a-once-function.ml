(* 
A function can declare that the closure it returns is usable at most once:
*)
let make_once_fn () : (unit -> int) @ once =
  let v @ unique = 42 in
  fun () -> v

(* 
Using it once is fine:
*)
let use_once () =
  let f = make_once_fn () in
  let result = f () in
  Printf.printf "%d\n" result

let () = use_once ()
(*=> 42 *)

(* 
Using it twice is rejected:
*)
let use_twice () =
  let f = make_once_fn () in
  let _ = f () in
  f ()
(*=> 
25 |   f ()
       ^
Error: This value is used here,
       but it is defined as once and has already been used at:
File "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L03-linearity/02-a-once-function.ml", line 24, characters 10-11:
24 |   let _ = f () in *)
