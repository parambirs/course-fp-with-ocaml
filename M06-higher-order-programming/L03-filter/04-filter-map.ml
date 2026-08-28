(* 
`filter_map`: filter and transform in one pass.

A common example: parse a list of strings into a list of integers, dropping the
strings that did not parse. With the tools we have so far:
*)
let parse_ints_v1 xs =
  xs
  |> List.map int_of_string_opt (* string list -> int option list *)
  |> List.filter Option.is_some (* drop None *)
  |> List.map Option.get        (* unwrap Some *)
(*=> val parse_ints_v1 : string list -> int list = <fun> *)

(* 
This works, but it walks the list three times and uses `Option.get`, which raises
an exception if it ever sees a `None`. The code knows the `None`s are gone, but
the type system does not.
*)

(* 
The standard library function `List.filter_map` packages "keep some, transform
the kept ones" into a single primitive. The function it takes returns an 
`'a option`: `None` means "drop this element", `Some y` means "keep `y` in the
output".
*)
let parse_ints xs = List.filter_map int_of_string_opt xs
(*=> val parse_ints : string list -> int list = <fun> *)

let _ = parse_ints [ "42"; "frog"; "13"; " "; "0"]
(*=> - : int list = [42; 13; 0] *)

(* 
Its type:
    
    val filter_map : ('a -> 'b option) -> 'a list -> 'b list

`filter_map` is the most general of the three "walk a list and transform"
operations: 
- `map` is `filter_map` where the function always returns `Some`
- `filter p` is `filter_map (fun x -> if p x then Some x else None)`
*)
