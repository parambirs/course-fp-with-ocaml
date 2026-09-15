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
The _abstraction function_ (AF) answers the first question (what does a concrete
value mean?): it maps each concrete representation value to the abstract value
it stands for. It is written as a comment on the representation type, because it
is for the implementer and maintainer, not the client. In `Rational` it reads:
"(p, q) represents the rational number p/q."

Two properties of the abstraction function deserve attention.

1. The AF is _many-to-one_. The pairs `(1, 2)`, `(2, 4)`, and `(3, 6)` all
  represent one-half. That is why the signature insists on an `equal` operation:
  the built-in `=` on the representation would call `(1, 2)` and `(2, 4)` different,
  but as rationals they are the same value, and `equal` (by cross-multiplication:
  `p1 * q2 = p2 * q1`) agrees.
2. The AF is _partial_. The pair `(3, 0)` maps to nothing; there is no such
  rational.

concrete (int * int)            abstract (rationals)
------------------------        ---------------------------
(1, 2)   (2, 4)   (3, 6)   ──▶   1/2
(0, 1)   (0, 7)            ──▶   0
(1, 0)   (3, 0)            ──▶   nothing (no such rational)
*)
let _ = Rational.equal half (Rational.make 2 4)
(*=> - : bool = true *)
