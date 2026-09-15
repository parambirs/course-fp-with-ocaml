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
Strengthening the invariant: canonical form.

The RI is not handed down; the implementer _chooses_ it, and the choice is a real
design decision with observable consequences. The previous `Rational` keeps the
weak invariant `q <> 0` and pays for it elsewhere: `equal` must cross-multiply,
and `to_string` prints `"2/4"`, which a client might not expect.

The alternative is to _strengthen_ the RI to demand a canonical form: the fraction
is always in lowest terms, and the denominator is always positive. 
*)

let rec gcd a b = if b = 0 then a else gcd b (a mod b)

let norm (p, q) = (* lowest terms via `gcd`; sign migrates to numerator *)
  let s = if q < 0 then -1 else 1 in
  let g = gcd (abs p) (abs q) in
  (s * p / g, s * q / g)

let canon_ok ((p, q) as r) =  (* rep_ok for the new, stronger invariant *)
  if q > 0 && gcd (abs p) q = 1 then r
  else failwith "RI violated: not canonical"

let _ = norm (2, 4)
(*=> - : int * int = (1, 2) *)

let _ = norm (1, -2)
(*=> - : int * int = (-1, 2) *)

(* 
These teaching implementations use machine `int`s. Their arithmetic specifications
assume all inputs and intermediate calculations fit, including the absolute
values and sign changes in `norm`. For example, `norm (1, min_int)` overflows
when negating the denominator; it remains negative, and `canon_ok` rejects it.
Normalisation cannot repair overflow. Unrestricted rational arithmetic would
require arbitrary-precision integers.
*)

module Rational_canon : RATIONAL = struct
  (* AF: (p, q) is p/q.   RI: q > 0, lowest terms. *)
  type t = int * int

  let make p q = 
    if q = 0 then invalid_arg "make" 
    else canon_ok (norm (p, q))

  let add (p1, q1) (p2, q2) =
    canon_ok (norm ((p1 * q2) + (p2 * q1), q1 * q2))

  let div (p1, q1) (p2, q2) = 
    if p2 = 0 then failwith "div: divide by zero"
    else canon_ok (norm (p1 * q2, q1 * p2))

  let equal (r1 : t) (r2 : t) = r1 = r2

  let to_string (p, q) = Printf.sprintf "%d/%d" p q
end
(* 
Every producer pipes its result through `norm` 
*)

let c = Rational_canon.make 2 4

let _ = Rational_canon.to_string c
(*=> - : string = "1/2" *)

let _ =
  Rational_canon.equal
    (Rational_canon.make 1 2)
    c
(*=> - : bool = true *)

(* 
A valid representation can still hold the wrong answer. For example, adding
`Rational_canon.make max_int 1` and `Rational_canon.make 1 1` produces
`min_int/1`. It satisfies the RI, but is mathematically wrong. This call 
violates our no-overflow assumption; the invariant check alone cannot detect
that violation.
*)

(* 
What moved (compared to `08-invariant-as-code.ml`? The work migrated into `norm`, 
which every producer now calls; in exchange, `equal` collapsed to the built-in
`=` (each abstract value now has exactly _one_ representation, so structural
equality is abstract equality), and `to_string` prints what a human expects.)

The same external contract, the `RATIONAL` signature, is satisfied by both 
modules; the client cannot tell which one they are using except by performance.
That is abstraction doing its job.

Neither choice is "right". The weak RI does less work per operation; the strong
RI makes observation and comparison trivial.
*)
