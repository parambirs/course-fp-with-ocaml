(* `float` type for IEEE-754 double-precision floating-point numbers. The
arithmetic operators on `float` are _different from_ the ones on `int`: 
addition is `+.`, multiplication is `*.`, and so on. The trailing `.` is part
of the operator name. *)
1.0 +. 2.5
(*=> - : float = 3.5 *)

1.0 + 2.5
(*=> Error: The constant 1.0 has type float but an expression was expected of type int *)

(* If you genuinely want to mix integer and float arithmetic in one expression,
you convert explicitly *)
float_of_int 1 +. 2.5
(*=> - : float = 3.5 *)

(* There is also `int_of_float`, which goes the other way (and truncates). The
standard library exposes these directly, in recent versions they are also available
as `Float.of_int` and `Float.to_int` with friendlier names. *)
