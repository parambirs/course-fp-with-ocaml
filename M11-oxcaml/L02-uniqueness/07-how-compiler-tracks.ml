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
How the compiler tracks "already used"

Each `unique` value has a single live _owner_ at any time. The owner is the
binding that the compiler believes has the unique reference. Operations like
`free`, `get`, `set` _transfer_ ownership: they consume the input owner and (in 
`get`'s and `set`'s case) introduce a new owner via the returned value.
*)
let okay (r : int t @ unique) =
  let _v, r = get r in  (* old r consumed, new r bound *)
  let r = set r 20 in   (* old r consumed, new r bound *)
  free r                (* old r consumed, nothing returned *)

(* 
In the `okay` example, watch the ownership pass through:
*)
let chain (r0 : int t @ unique) =
  let _v, r1 = get r0 in  (* ownership passed from r0 to r1 *)
  let r2 = set r1 20 in   (* passed from r1 to r2 *)
  free r2                 (* r2 consumed, no new owner *)
(* 
The shadowing names hide this, but the compiler is bookkeeping exactly that
chain. 
*)
