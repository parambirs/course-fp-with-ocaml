(* 
Suppose we parse a number from a string, double it, check it is in range, and
print it. Each step might fail, so each returns an `'a option`: `Some x` on 
success, `None` on failure.
*)
let parse_int s = int_of_string_opt s
let double x = if x > max_int / 2 then None else Some (x * 2)
let small x = if x < 100 then Some x else None
let print_num x =
  print_endline (string_of_int x);
  Some ()

(* 
Each `None` here marks a real failure mode. Only `print_num` always succeeds,
but it still returns `Some ()` so that every step shares the same `'a -> 'b option`
shape: that uniformity is exactly what lets us chain them.
*)

let demo s =
  match parse_int s with
  | None -> None
  | Some x -> (
      match double x with
      | None -> None
      | Some y -> (
          match small y with
          | None -> None
          | Some z -> print_num z))
(*=> val demo : string -> unit option = <fun> *)

(* 
Every step has _exactly the same shape_: "if the previous step is `None`, return
`None`; otherwise unwrap and continue". That repetition is the signal to pull 
out an abstraction.
*)
