(* 
The standard library predefines a handful of exception constructors that show
up routinely in OCaml code:
- `Failure of string` is raised by `failwith "..."`. It signals "the function 
  was called in a way the documentation forbids."
- `Invalid_argument of string` is raised by `invalid_arg "..."`. Used for
  outright invalid inputs. `String.get s i` with `i` out of range, for instance.
- `Not_found` is raised by lookup functions when the key is absent. `List.assoc`,
  `Hashtbl.find`, and many others raise it.
- `Division_by_zero` is raised by `/` and `mod` on integer zero.
- `End_of_file` is raised by reading-from-channel functions when they hit the
  end of input.
- `Assert_failure of (string * int * int)` is raised by the built-in `assert`
  keyword when its condition is false. The payload is `(file, line, column)` of
  the failing assertion, filled in automatically by the compiler.
*)

(* 
`assert` is a syntactic form, not a function. If the precondition holds, `assert`
returns `()` and evaluation continues. 
*)
let halve x =
  assert (x mod 2 == 0);
  x / 2
(*=> val halve : int -> int = <fun> *)

let _ = halve 10
(*=> - : int = 5 *)

let _ = halve 11
(*=>
Exception:
Assert_failure
 ("/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M07-side-effects-and-modular-programming/L03-exceptions/07-built-in-exceptions.ml",
  22, 2).  *)

(* 
The special form `assert false` is an idiom: it always raises and has the 
polymorphic type `'a`, so you can use it anywhere to mark a code path as
unreachable. Use this when the type system can't see that a case is impossible
(a partial `match` you have manually checked, for instance).
*)
