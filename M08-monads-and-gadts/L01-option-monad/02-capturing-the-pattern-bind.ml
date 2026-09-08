let parse_int s = int_of_string_opt s
let double x = if x > max_int / 2 then None else Some (x * 2)
let small x = if x < 100 then Some x else None
let print_num x =
  print_endline (string_of_int x);
  Some ()

(* 
Lift the repetition into a function. It takes an `option` and a continuation
saying "what to do if we have a value", and returns the next `option`. With it
the four nested matches flatten to a vertical sequence, one `bind` per step.
*)
let bind opt f =
  match opt with None -> None | Some x -> f x
(*=> val bind : 'a option -> ('a -> 'b option) -> 'b option = <fun> *)

(* 
let demo s =
  match parse_int s with
  | None -> None
  | Some x -> (
      match double x with
      | None -> None
      | Some y -> (
          match small y with
          | None -> None
          | Some z -> print_num z)) *)
let demo s =
  bind (parse_int s) (fun x ->
    bind (double x) (fun y ->
      bind (small y) (fun z -> print_num z)))
(*=> val demo : string -> unit option = <fun> *)

(* 
`bind` collapses the three `None -> None` arms into one definition, but it is
still noisy
*)

(* we can reformat the code to reduce indentation and make it easier to read *)
let demo s =
  bind (parse_int s) (fun x ->
  bind (double x) (fun y ->
  bind (small y) (fun z -> 
  print_num z)))

(*
And we can use `@@` to get rid of parentheses:
*)
let demo s =
  bind (parse_int s) @@ fun x ->
  bind (double x) @@ fun y ->
  bind (small y) @@ fun z -> 
  print_num z
(*=> val demo : string -> unit option = <fun> *)

(* 
OCaml has one more piece of sugar that closes the gap (`let*`)
*)
