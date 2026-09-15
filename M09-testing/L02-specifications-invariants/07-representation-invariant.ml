module type RATIONAL = sig
  type t

  (** [make p q] is p/q.
      Raises [Invalid_argument] if [q = 0]. *)
  val make : int -> int -> t

  (** [add r1 r2] is r1 + r2. *)
  val add : t -> t -> t

  (** [div r1 r2] is r1 / r2.
      Raises [Failure] if [r2] is zero. *)
  val div : t -> t -> t

  (** [equal r1 r2] is whether r1 equals r2. *)
  val equal : t -> t -> bool

  (** [to_string r] is r rendered as ["p/q"]. *)
  val to_string : t -> string
end

module Rational : RATIONAL = struct
  (* AF: (p, q) represents the rational p/q.  (Abstraction function)
     RI: q <> 0.                              (Representation Invariant) *)
  type t = int * int

  let make p q = if q = 0 then invalid_arg "make" else (p, q)

  let add (p1, q1) (p2, q2) =
    ((p1 * q2) + (p2 * q1), q1 * q2)

  let div (p1, q1) (p2, q2) = (p1 * q2, q1 * p2)

  let equal (p1, q1) (p2, q2) = p1 * q2 = p2 * q1

  let to_string (p, q) =
    string_of_int p ^ "/" ^ string_of_int q
end

let half = Rational.make 1 2
let third = Rational.make 1 3

(* 
The _representation invariant_ (RI) answers the second question: it is the
predicate that separates legal representations from illegal ones. For `Rational`,
the RI is one clause: `q <> 0`.

The RI is an _internal_ contract, among the operations of the module. Every
operation may **assume** the RI holds of any `t` it receives, and must
**guarantee** the RI holds of any `t` it creates. If both halves hold for every
operation, then no client, composing operations from outside, can ever get their
hands on an illegal value.

The assume half is what makes the RI _useful_: `add` does not check its arguments
for zero denominators, and it does not need to, because no legal `t` has one.

The guarantee half is what makes the RI _true_: `make` rejects `q = 0` at the
boundary, and each operation must produce only legal pairs.

This is also why the type being _abstract_ matters so much. If the signature
exposed `type t = int * int`, a client could write `(3, 0)` directly. Abstraction
is what gives the module a boundary at which the invariant can be enforced. RI
is the precise statement of _what_ the encapsulation in the module is protecting.
*)
