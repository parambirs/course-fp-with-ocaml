(* `let` is how you give a name to a value. *)
let pi = 3.14159
(*=> val pi : float = 3.14159 *)

(* The keyword `val` is the toplevel's way of saying "here is a name binding";
it is not part of the OCaml source code. *)

let area_of_circle r = pi *. r *. r
(*=> val area_of_circle : float -> float = <fun> *)

(* `let name args = body` defines a function `name` taking `args` and returning
the value of `body`. *)
let _ = area_of_circle 2.0
(*=> - : float = 12.56636 *)

(* Bindings are **immutable** by default. `let pi = 3.14159` does NOT create a
variable cell; just names a value. 

Bindings are not addresses. In C, `int pi = 3` allocates a slot in memory and
stores 3 there; later, `pi = 4` writes 4 to that slot. In OCaml, `let pi = 3.14159`
does _not_ allocate anything; it just introduces a name. The compiler is free 
to inline the value wherever the name is used, share it across uses, or skip 
allocating anything for it at all. Names are not storage.
*)

(* Let in expressions *)
(* You can introduce a name local to an expression with `let ... in` *)
let circle_area r =
	let r_sq = r *. r in
	3.14159 *. r_sq
(*=> val circle_area : float -> float = <fun> *)

(* The name `r_sq` is in scope from the `in` keyword to the end of the enclosing
expression (in this case, the body of `circle_area`). *)

let _ = circle_area 5.0
(*=> - : float = 78.53975 *)

(* 
let v/s let...in 

At the top level (in the toplevel or at the start of a file), `let name = value`
introduces a _global_ binding that is visible from that point onward. Inside
an expression, `let name = value in expr` introduces a _local_ binding that is
in scope only inside `expr`.

The first is a declaration, the second is an expression.
*)
