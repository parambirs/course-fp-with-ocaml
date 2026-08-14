(* 
The `'a` in `'a lst` is OCaml's syntax for a *type variable*. 
The naming convention:
- A regular variable is a name standing for an unknown *value* (e.g. `x`, `n`)
- A type variable is a name standing for an unknown *type*.

OCaml writes type variables with a single quote followed by an identifier: `'a`,
`'b`, `'key`, `'value`. The convention is to use `'a` and `'b` most of the time,
pronounced "alpha" and "beta" (or just "quote a" and "quote b"). 

Other languages have the same idea under different syntax:
- Java: `List<T>`
- C++: `std::vector<T>`
- Rust: `Vec<T>`
*)
