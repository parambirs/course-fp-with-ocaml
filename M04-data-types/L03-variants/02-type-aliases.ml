(* 
OCaml lets you give a short name to an existing type. This is called a _type
alias_ (or _type abbreviation_):
*)
type point = float * float
type points = point list

(* 
After these declarations, `point` and `float * float` are _the same type_; the
compiler treats them as interchangeable. The name exists purely for readability,
not type safety.
*)
let origin : point = (0.0, 0.0)
(*=> val origin : point = (0., 0.) *)

(* 
Aliases are useful when the underlying type is verbose, when the same compound
type shows up in many signatures, or when the name carries information beyond
the structure.

They are *not* useful when you want type safety between two structurally-identical
concepts. `type ms = int` and `type fps = int` are both `int` to the compiler;
you can freely substitute one for the other. For real type safety here, you need
a record or a single-constructor variant.
*)
