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
Suppose we have a unique reference and write a closure that frees it:
*)
let wat () =
  let t = alloc 42 in   (* t : int t @ unique *)
  let f () = free t in  (* closure captures t *)
  f ();                 (* OK: free t *)
  f ()                  (* uh oh: double-free? *)
(*=> 
28 |   f ()                  (* uh oh: double-free? *)
       ^
Error: This value is used here,
       but it is defined as once and has already been used at:
File "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L02-uniqueness/09-puzzle-unique-in-closure.ml", line 27, characters 2-3:
27 |   f ();                 (* OK: free t *) *)

(* 
"Defined as once". The error is not about `t`; it is about `f`, and it names a
mode this lecture has not introduced. The compiler has quietly given the closure
a mode on a _different axis_, one that tracks how many times a value may be used
in the future, and rejected the second call on those grounds.

That axis is **linearity** (next lecture). Uniqueness alone is not enough; the
moment a unique value hides inside a closure, "no other references" stops being
the property that protects you, and "how many times can this be called" takes
over.
*)
