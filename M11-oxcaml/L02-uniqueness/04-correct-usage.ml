module type Unique_ref = sig
  type 'a t
  val alloc : 'a -> 'a t @ unique
  val free : 'a t @ unique -> unit
  val get : 'a t @ unique -> 'a Modes.Aliased.t * 'a t @ unique
  val set : 'a t @ unique -> 'a -> 'a t @ unique
end

module M : Unique_ref = struct
  type 'a t = { mutable value : 'a }
  let alloc x = { value = x }
  let free _t = ()  (* deallocation elided *)
  let get t =
    let a = Modes.Aliased.{ aliased = t.value } in
    a, t
  let set t x = t.value <- x; t
end

open M

(* 
Correct usage: the ownership chain
----------------------------------

A well-typed client looks like this:
*)
let okay (r : int t @ unique) =
  let _v, r = get r in  (* old r consumed, new r bound *)
  let r = set r 20 in   (* old r consumed, new r bound *)
  free r                (* old r consumed, nothing returned *)

(* 
Each operation:
- takes the current `r`,
- (except `free`) hands back a fresh one to shadow into the same name.

The shape is the _linear ownership chain_. After `free`, no `r` exists.
*)
