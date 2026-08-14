(* 
A variant constructor can carry a value of *the same type*. That self-reference 
makes it possible to describe data of *unbounded size* with a *fixed type 
declaration: lists of any length, trees of any depth, arithmetic expressions of 
any complexity.

Recursion at the *function* level and at the *type* level go together: a recursive
type asks for a recursive function to process it, and the structural shape of
the recursion mirrors the shape of the type.
*)

(* 
Recursive variant: a list of integers. Conceptually, a list is either empty, or 
has a head element and a *smaller list* of the same kind.
*)
type intlist = INil | ICons of int * intlist

(* 
`INil` is the empty list. `ICons` carries an `int` (the head) and another `intlist`
(the tail). The interesting bit is that the type `intlist` appears *inside its
own definition*.
*)
let ints = ICons(1, ICons(2, ICons(3, INil)))
(*=> val ints : intlist = ICons (1, ICons (2, ICons (3, INil))) *)

(* 
The names `Nil` and `Cons` (with various prefixes/spellings) come from Lisp,
which used them in the 1950s for exactly this shape.
*)

(* 
A list of strings
*)
type stringlist = SNil | SCons of string * stringlist

let strings = SCons("hello", SCons("world", SNil))
(*=> val strings : stringlist = SCons ("hello", SCons ("world", SNil)) *)

(* 
The duplication feels mechanical. If we also want `pointlist`, `shapelist`, etc.,
every type would have its own copy of the same two-case shape. OCaml has a 
way to write the shape *once*, with the element type as a parameter.
*)

(* 
Parameterised variants
----------------------
The trick is to leave the element type as a parameter on the left of the `=`, 
using OCaml's *type-variable* syntax: a single quote followed by an identifier.
*)
type 'a lst = Nil | Cons of 'a * 'a lst

let ints = Cons(1, Cons(2, Cons(3, Nil)))
(*=> val ints : int lst = Cons (1, Cons (2, Cons (3, Nil))) *)

let strings = Cons("hello", Cons("world", Nil))
(*=> val strings : string lst = Cons ("hello", Cons ("world", Nil)) *)

(* 
The element type is fixed *per value*, not per declaration. There is no way to
mix integers and strings inside the same list. Each `'a` inside a single value
is the *same* type.
*)


