(* 
The result monad: failure with information

`option` says "maybe a value". `result` says "either a value, or an error with
a payload". The plumbing is identical to the option monad; only the failure
type changes.
*)

(* Result.bind = option's bind, with Ok/Error for Some/None *)
let bind r f =
  match r with Ok x -> f x | Error e -> Error e
(*=> 
val bind : ('a, 'b) result -> ('a -> ('c, 'b) result) -> ('c, 'b) result = *)

let ( let* ) = bind

let parse_int_msg s =
  match int_of_string_opt s with
  | Some n -> Ok n
  | None -> Error ("not an int: " ^ s)
(*=> val parse_int_msg : string -> (int, string) result = <fun> *)

let double_r x =
  if x > max_int / 2 then Error "overflow" else Ok (x * 2)
(*=> val double_r : int -> (int, string) result = <fun> *)

let small_r x = if x < 100 then Ok x else Error "too big"
(*=> val small_r : int -> (int, string) result = <fun> *)

let print_num_r x =
  print_endline (string_of_int x);
  Ok ()
(*=> val print_num_r : int -> (unit, 'a) result = <fun> *)

let demo s =
  let* x = parse_int_msg s in
  let* y = double_r x in
  let* z = small_r y in
  print_num_r z
(*=> val demo : string -> (unit, string) result = <fun> *)

let _ = demo "5"
(*=>
10
- : (unit, string) result = Ok ()  *)

let _ = demo "frog"
(*=> - : (unit, string) result = Error "not an int: frog" *)

let _ = demo "200"
(*=> - : (unit, string) result = Error "too big" *)

(* 
- Same shape as the option-monad demo; failure now names _why_.
- The first `Error` to fire is returned; later steps do not run. That is what
  you usually want from sequential code. (If instead you want to collect _all_
  errors, as when validating a form, that is the _applicative_ or _validation_
  pattern, a sibling shape we do not pursue in this course.)

The rule of thumb: use `option` when "no value" is the whole story, and `result`
when the failure deserves a reason, typically at module boundaries and 
user-facing APIs.

The stdlib ships exactly the above `bind` as `Result.bind`.
*)
