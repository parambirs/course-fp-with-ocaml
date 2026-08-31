(* 
A `ref` is a mutable box
*)
let counter = ref 0
(*=> val counter : int ref = {contents = 0} *)

let () = counter := 1
let () = counter := 2

let _ = !counter
(*=> - : int = 2 *)

(* 
- `ref x` creates a mutable cell holding `x`
- `!cell` reads the current value (dereferencing)
- `cell := y` writes a new value into the cell

- The cell itself has type `int ref`
- The contents (`!counter`) have type `int`
*)

(* 
Why three operators? `ref`, `:=` and `!`?

In C you write `int counter = 0` to create and `counter = 1` to update; in Python, 
`counter = 0` does both. OCaml separates the three: `ref` allocates a cell on the
heap, `:=` mutates a cell that already exists, and `!` reads from a cell.

- Creation: `let counter = ref 0` binds a _name_ to a _fresh cell_ containing 0.
- Read: `!counter` reads from the cell
- Write: `counter := 1` writes to the cell
- C makes this same distinction implicitly with pointers: `malloc` creates, 
  `*p = 1` writes, `*p` reads.
- OCaml just makes it explicit at the syntax level. OCaml's `ref` is essentially
  a heap-allocated single-cell pointer with named operations.
*)
