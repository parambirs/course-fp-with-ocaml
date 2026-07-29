(* 
The reason the static type system is bearable in OCaml is _type inference_: the
compiler works out what types your expressions have without you having to write
them down. OCaml's inference is based on the Hindley-Milner algorithm:

1. Every expression has some type. Initially the compiler treats each unknown
type as a fresh type variable ('a, 'b, ...).
2. Operators and literal forms generate _constraints_: `+` says its operands
must be `int` and its result is `int`. The literal `3.14` says it is `float`. A 
function call says the argument's type must match the function's parameter type.
3. The compiler collects all these constraints and _solves_ them: it finds a 
consistent assignment of types to every expression in the program. If no consistent
assignment exists, you get a type error.
4. The final inferred type of each binding is reported.
*)

let mean x y = (x + y) / 2
(*=> val mean : int -> int -> int = <fun> *)
(* Zero annotations written. Compiler did the work. *)

let mean_f x y = (x +. y) /. 2.0
(*=> val mean_f : float -> float -> float = <fun> *)
(* 
A different operator changes everything!  
**Secret**: operators carry type information.

**The operator drives the inference**.
*)

let mag x y = sqrt ((x *. x) +. (y *. y))
(*=> val mag : float -> float -> float = <fun> *)

(*
When to write annotations

Use annotations to:
- document a public API (the annotation is the contract)
- pin down a too-general inferred type
- localise a confusing type error

For Module signatures (.mli files), annotations **are the API**.

For everyday local helpers, **leave them off**.
*)
