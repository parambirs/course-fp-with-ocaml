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
`rep_ok`: the invariant as code

The convention, taken from CS3110, is a function `rep_ok` that returns its
argument unchanged if the RI holds and raises otherwise. Here is `Rational` with
the check threaded through every operation that creates a representation value:
*)
module Rational : RATIONAL = struct
  (* AF: (p, q) represents the rational p/q.
     RI: q <> 0. *)
  type t = int * int

  let rep_ok ((_, q) as r) =
    if q = 0 then failwith "RI violated" else r

  let make p q = 
    if q = 0 then invalid_arg "make" else rep_ok (p, q)

  let add (p1, q1) (p2, q2) =
    rep_ok ((p1 * q2) + (p2 * q1), q1 * q2)

  let div (p1, q1) (p2, q2) = rep_ok (p1 * q2, q1 * p2)

  let equal (p1, q1) (p2, q2) = p1 * q2 = p2 * q1

  let to_string (p, q) = Printf.sprintf "%d/%d" p q
end

(* 
The shape is worth memorizing: identity function `rep_ok` wraps every spot 
where a representation is **born**.

A bug `rep_ok` catches early:
*)
let zero = Rational.make 0 5
let half = Rational.make 1 2

let _ = Rational.div half zero 
(*=> Exception: Failure "RI violated". *)

(* 
The buggy `div` forgot its divide-by-zero check. Recall the faults-vs-failures
vocabulary from the previous lecture.
  - Without `rep_ok`: the fault stays silent: `div` returns `(2, 0)`, the client
    passes it onward, and the _failure_ finally surfaces far away, e.g. in 
    `to_string` output like `"2/0"`, or in an `equal` that returns nonsense, far
    from the fault.
  - With `rep_ok`: the failure happens inside `div`, in the same stack frame as 
    the fault.

The correct `div`, for the record, should check `p2 = 0` and raise `Failure "div: 
divide by zero"` as its spec promises. 
*)
