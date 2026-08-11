(* 
A tuple is a fixed-size bundle of values, possibly of different types, identified
by _position_. The number of components a tuple carries is called its _arity_
(borrowed from logic: "arity" is the number of arguments a relation takes). The
pair `(3, "hello")` is a tuple of arity two; the triple `(1, 2.0, true)` is a
tuple of arity three.
*)

(* 
Together, tuples, records, and variants are the three building blocks for 
_every_ data type in OCaml.

- Tuples: bundle by position, e.g. `(3, "hi")`
- Records: bundle by name, e.g. `{x = 3; y = 4}`.
- Variants: "one of several shapes", e.g. `Some 3` vs `None`.

Use a tuple when:
- small, fixed bundle (2, 3, maybe 4)
- possibly different types
- shape is obvious `(x, y)`, `(key, value)`.

Don't use a tuple when:
- you want access by name (use a record)
- ten components (use a record)
- number of values varies (use a list)

Rule of thumb: two or three things, positions speak for themselves.

The "rule of thumb" is informal but practical. A 2D point is a pair: `(x, y)`.
Nobody confuses which is the abscissa. A key-value entry is a pair: `(key, value)`.
The convention is universal enough that the position is self-documenting. 
But a "person" with a `first_name`, `last_name`, `age`, `phone`, `email`, 
`address` is _not_ a 6-tuple, even though you could technically write it that way.
*)
let pair = (3, true)
(*=> val pair : int * bool = (3, true) *)

let triple = (1, "two", 3.0)
(*=> val triple : int * string * float = (1, "two", 3.) *)

let nested = ((1, 2), (3, 4))
(*=> val nested : (int * int) * (int * int) = ((1, 2), (3, 4)) *)

(* 
The `*` in a _type position_ is read as "and": "an `int` and a `bool`",
"an `int` and a `string` and a `float`".

There is no ambiguity for the compiler: the `*` between `int` and `bool` is in
a _type position_, and the `*` in `3 * 4` is in a _value position_. 

The mathematical reason for the symbol is that _the set of values of type 
`int * bool` is the Cartesian product of the set of `int`s and the set of 
`bool`s_. Every pair is one `int` paired with one `bool`; the number of distinct
pairs is `|int| * |bool|`. Hence the name _product type_, and hence the `*`.
Records are also product types (just with named components instead of positional
ones). Variants are _sum types_.
*)

(* 
TUples have a fixed size as part of their type.
*)
let _ : int * int = (1, 2)
let _ : int * int * int = (1, 2, 3)

(* 
These two values have _different types_. Each tuple shape is its own type, 
distinguished by both the arity and the types of the components.
*)
let _ : int * int = (1, 2, 3)		(* ERROR! *)
(*=>
Error: This expression has type 'a * 'b * 'c
       but an expression was expected of type int * int
*)
