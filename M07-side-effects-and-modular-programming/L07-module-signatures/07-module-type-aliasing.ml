(* 
A signature can be given a name and reused, just like a `let` binding for a value.
*)

module type ORDERED = sig
  type t

  val compare : t -> t -> int
end

module Int_ord : ORDERED = struct
  type t = int

  let compare = Int.compare
end

module String_ord : ORDERED = struct
  type t = string

  let compare = String.compare
end

(* 
We have defined a signature `ORDERED` for "any type with a `compare` operation"
and provided two modules that fit.

Note that `compare` returns an `int`: it follows the standard three-way contract
(negative if the first argument is smaller, zero if equal, positive if larger).
`Int.compare` and `String.compare` both honour the three-way contract, which is
why we reach for them.

This is how OCaml encodes what Haskell calls a _type class_ (`Ord`, the class of
types with ordering). The difference is just where the polymorphism lives: in
Haskell, the class is part of the _type system_ and the dispatch is implicit;
in OCaml, the implementation is in a _module_ and you pass the module explicitly
to whoever needs it.

This explicit-module approach scales to the _functor_ mechanism (next lecture).
*)
