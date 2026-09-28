module type Unique_ref = sig
  type 'a t
  val alloc : 'a -> 'a t @ unique
  val free : 'a t @ unique -> unit
  val get : 'a t @ unique -> 'a Modes.Aliased.t * 'a t @ unique
  val set : 'a t @ unique -> 'a -> 'a t @ unique
end

(* 
The implementation
*)
module M : Unique_ref = struct
  type 'a t = { mutable value : 'a }
  let alloc x = { value = x }
  let free _t = ()  (* deallocation elided *)
  let get t =
    let a = Modes.Aliased.{ aliased = t.value } in
    a, t
  let set t x = t.value <- x; t
end

(* 
Compiler tracks each unique binding through assignments, matches, applications;
rejects any aliasing of a unique value.

The `Modes.Aliased.{ aliased = t.value }` wrapper on the value returned by `get`
is the production-shaped escape hatch: it tells the compiler "this field is
aliased, even inside an otherwise unique container". Without it the deep-
uniqueness rule would demand the value itself be unique, which is rarely what
the caller wants when reading.
*)

(* 
A subtle test: change `set` to use `Fun.id`. Same behaviour, but `Fun.id` is a
normal-mode function the compiler cannot prove preserves uniqueness.

The ascription fails because the rewritten set does not satisfy 
`'a t @ unique -> 'a -> 'a t @ unique`
*)
module M_bad : Unique_ref = struct
  type 'a t = { mutable value : 'a }
  let alloc x = { value = x }
  let free _t = ()
  let get t =
    let a = Modes.Aliased.{ aliased = t.value } in
    a, t
  let set t x = 
    t.value <- x; 
    let t' = Fun.id t in  (* compiler cannot prove unique *)
    t'
end
(*=> 
The compiler rejects this with a message that the function does not satisfy the 
signature: `'a t -> 'a -> 'a t` is not compatible with 
`'a t @ unique -> 'a -> 'a t @ unique`. 
*)
