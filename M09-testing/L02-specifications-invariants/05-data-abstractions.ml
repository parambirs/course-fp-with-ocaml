(* 
For a single function, the contract talks about inputs and outputs. For a _data 
abstraction_, a module exporting an abstract type and operations on it, there is
more to say. 

A module signature declare `type t` without a definition, and the structure picks
a concrete representation the client never learns. Here is the running example, 
an abstraction for rational numbers:
*)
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

(* 
`type t` is abstract: the client sees the contract, never the representation.

The obvious representation is a pair of integers, the numerator and the 
denominator.
*)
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

(* 
It behaves the way the contract promises:
*)
let half = Rational.make 1 2
let third = Rational.make 1 3
let _ = Rational.to_string (Rational.add half third)
(*=> - : string = "5/6" *)

(* 
The moment we pick a representation (e.g. `int * int`), two questions appear that
the function-spec vocabulary cannot answer.

First: _what does a concrete value mean?_ The pair `(1, 2)` is just two integers;
we intend it as the rational one-half. Is `(2, 4)` also one-half? Is `(3, 0)`
anything at all?

Second: _which concrete values are legal?_ If `(3, 0)` is nonsense (there is no
rational 3/0), then every operation in the module must avoid ever _creating_ it,
and may _assume_ it never receives it. That assumption is invisible in the types.

Writing down their answers is the module-level analogue of writing a function
spec.
*)
