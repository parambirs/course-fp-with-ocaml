(* 
The example is a "manually managed" reference: a cell whose memory is _not_ 
under the GC's control, with explicit `alloc` and `free` operations.

The unsafe version of the interface:
*)
module type Unsafe_ref = sig
  type 'a t
  val alloc : 'a -> 'a t
  val free : 'a t -> unit   (* nothing stops use-after-free *)
  val get : 'a t -> 'a
  val set : 'a t -> 'a -> unit
end
(* 
This is essentially the C-pointer API: explicit allocation, explicit free. 
Nothing in the type stops you from calling `free` twice, or calling `get` after
`free`.
*)

(* 
Uniqueness lets us tighten the signatures:
*)
module type Unique_ref = sig
  type 'a t
  val alloc : 'a -> 'a t @ unique
  val free : 'a t @ unique -> unit
  val get : 'a t @ unique -> 'a Modes.Aliased.t * 'a t @ unique
  val set : 'a t @ unique -> 'a -> 'a t @ unique
end
(* 
- `alloc : 'a -> 'a t @ unique` mints a fresh reference and _guaratees_ it is
  unique: no other references to it exist (it was just created).
- `free : 'a t @ unique -> unit`: takes a unique reference and consumes it. 
  After the call, the caller's binding cannot be used again.
- `get : 'a t @ unique -> 'a Modes.Aliased.t * 'a t @ unique`: To read the value,
  we _consume_ the unique reference and hand the caller back two things: the
  contents wrapped in `Modes.Aliased.t` (so the reader can alias it freely),
  and a _fresh_ unique reference to the same cell. The caller's original binding
  is gone. The `Modes.Aliased` wrap on the value is necessary because OxCaml's
  deep-uniqueness rule otherwise insists every component of a unique pair is
  itself unique, which would prevent the caller from copying the read-out value.
- `set : 'a t @ unique -> 'a -> 'a t @ unique`: same shape: consume, install,
  return a fresh unique handle.

The pattern across all of these is: every operation takes the unique reference,
the original binding is consumed, and (except for `free`) a fresh unique 
reference is returned to chain through.
*)
