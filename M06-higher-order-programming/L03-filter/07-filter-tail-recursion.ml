(* 
Tail recursion and `filter`

The naive recursive implementation is not tail-recursive:
*)
let rec filter p = function
  | [] -> []
  | h :: t -> if p h then h :: filter p t else filter p t
(*=> val filter : ('a -> bool) -> 'a list -> 'a list = <fun> *)

(* 
In the "keep" branch, the cons `h :: filter p t` does work after the recursive
call. You can make it stack-safe by hand with exactly the accumulator-and-reverse
trick we showed for `map`:
*)
let filter p xs = 
  let rec go acc = function
  | [] -> List.rev acc
  | h :: t -> if p h then go (h :: acc ) t else go acc t
  in
  go [] xs
(*=> val filter : ('a -> bool) -> 'a list -> 'a list = <fun> *)

(* 
The standard library does not need the trick: just as with `List.map`, modern
OCaml compiles `List.filter` with tail recursion modulo cons, so the natural
cons-onto-the-recursive-call definition is stack-safe out of the box. 

For practical purposes, both versions are fine on lists of any length you are
likely to meet.
*)
