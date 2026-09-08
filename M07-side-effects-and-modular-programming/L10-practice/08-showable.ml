(* 
Part 2: modules and functors
*)

(* 
Problem 8: `Showable` modules
-----------------------------

Given the signature

    module type Showable = sig
      type t
      val string_of_t : t -> string
    end

implement two modules, `IntShowable` and `FloatShowable`, that satisfy it. Use 
the standard library's `string_of_int` and `string_of_float` for the 
`string_of_t` functions.
*)
module type Showable = sig
  type t

  val string_of_t : t -> string
end

(* Implement IntShowable and FloatShowable below. *)
module IntShowable : Showable with type t = int = struct
  type t = int

  let string_of_t = string_of_int
end

module FloatShowable : Showable with type t = float = struct
  type t = float

  let string_of_t = string_of_float
end

(* 
The `with type t = int` is the key detail: a bare `: Showable` would make `t`
_abstract_, so the test `IntShowable.string_of_t 10` would not type-check 
(`10` is an `int`, not the opaque `IntShowable.t`). The `with type` constraint
exposes the equation `t = int` to the outside while still checking the module
against the signature.
*)
