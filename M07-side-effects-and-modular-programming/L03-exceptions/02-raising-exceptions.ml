(* 
To raise an exception, apply the primitive `raise` to an exception value:
*)
exception Negative_input

let rec factorial n =
  if n < 0 then raise Negative_input
  else if n = 0 then 1
  else n * factorial (n - 1)
(*=> val factorial : int -> int = <fun> *)

let _ = factorial 5
(*=> - : int = 120 *)

let _ = factorial (-5)
(*=> Exception: Negative_input. *)

(* 
The standard library gives `raise` the unusual type:

    val raise : exn -> 'a

Read the signature literally: it claims to take an `exn` and produce a value of
_any_ type the caller asks for. The reason that this is sound is that `raise`
_never actually returns a value_. It transfers control to the nearest handler.
The result type can be anything because no result will even flow back through
it. Without this polymorphism, the language would need a separate `raise_int`,
`raise_string`, `raise_bool`, and so on.
*)
