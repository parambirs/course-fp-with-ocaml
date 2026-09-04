(* 
An _exception_ in OCaml is a kind of value, much like a variant constructor. It
has its own type, `exn`. You declare a new exception with the `exception`
keyword:
*)
exception Negative_input
exception Bad_index of int
exception Parse_error of string * int (* message + offset *)

(* 
`Negative_input` is a nullary exception constructor, like `None` in `option`.
`Bad_index 7` is a payload-carrying value, like `Some 7`.

The standard library predefines a handful of these (`Failure`, `Not_found`,
`Division_by_zero`, ...); you can declare your own.
*)

(* 
The language offers two primitives for exceptions:
- `raise EXN_VAL`: evaluation of the surrounding expression stops; the exception
  propagates _up_ the call stack until something catches it. If nothing catches
  it, the program halts and prints the exception's name (and payload) to 
  standard error.
- `try EXPR with PATTERN -> HANDLER` runs `EXPR`; if it raises an exception
  matching `PATTERN`, runs `HANDLER` instead.
*)
