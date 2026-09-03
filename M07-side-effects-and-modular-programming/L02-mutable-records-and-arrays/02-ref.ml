(* 
A `ref` is just a record with one mutable field
*)
type 'a ref = { mutable contents : 'a }

(* 
The operators `!` and `:=` are just shorthand for accessing and updating that field:
- `!r` is `r.contents`
- `r := x` is `r.contents <- x`
*)

(* 
For named mutable state, the record form is often more readable: `c.n <- c.n + 1`
reads like an imperative assignment.

The `ref` form with `!` and `:=`, is more concise when you have a single cell.

Both compile to the same thing.
*)
