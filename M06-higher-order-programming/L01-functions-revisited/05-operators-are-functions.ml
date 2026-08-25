(* 
Any OCaml infix operator can be turned into a regular function by wrapping it in
parentheses. The operator `+` is normally infix, but `(+)` is a normal two-argument
function value.
*)
let _ = 3 + 4
(*=> - : int = 7 *)

let _ = 3 * 4
(*=> - : int = 12 *)

let _ = "hi " ^ "there"
(*=> - : string = "hi there" *)

(* 
Notice the small piece of whitespace inside `( * )`. Without the spaces, OCaml
parses it as the start of a comment. So the convention for the multiplication
operator is to write it with spaces: `( * )`.
*)

(* 
Combining operators-as-functions with partial application gives a particularly
compact higher-order idiom:
*)
List.map ((+) 10) [ 1; 2; 3 ]
(*=> - : int list = [11; 12; 13] *)

(* 
`(+) 10` is the function `add 10`: we have applied `(+)` to one of its arguments,
leaving a function from `int` to `int`. We then pass that function directly to 
`List.map`. You will see this pattern repeatedly in idiomatic OCaml.
*)
