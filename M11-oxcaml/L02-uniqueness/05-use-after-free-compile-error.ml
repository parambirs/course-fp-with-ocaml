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
Use-after-free: a compile error
----------------------------------
*)
let use_after_free (r : int t @ unique) =
  free r;
  get r

(*=> 
27 |   get r
           ^
Error: This value is used here, but it has already been used as unique at:
File "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L02-uniqueness/05-use-after-free-compile-error.ml", line 26, characters 7-8:
26 |   free r; *)