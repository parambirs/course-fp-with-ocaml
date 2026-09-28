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

let dup r = (r, r)

let aliases () =
  let r = alloc 42 in
  dup r
(*=> val aliases : unit -> int M.t * int M.t = <fun> *)

(* 
The two components of the returned pair are at mode `aliased` (the default for
the pair type returned by `dup`). The compiler accepts the call to `dup`, 
because `dup` requires its arguments at mode `aliased`, and the unique `r` can
be coerced down.

But now the two components are aliased. They can no longer be passed to `free`,
`get`, or `set`:
*)
let oops () =
  let r = alloc 42 in   (* r : int t @ unique *)
  let a, _b = dup r in  (* coerced to aliased *)
  free a                (* error: aliased, expected unique *)
(*=> 
40 |   free a
            ^
Error: This value is "aliased"
         because it is an element of the tuple at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L02-uniqueness/08-aliasing-unique-ref.ml", line 39, characters 14-19
         which is "aliased".
       However, the highlighted expression is expected to be "unique". *)  

(* 
Once you coerce a unique reference to aliased, you cannot get uniqueness back.
The library has lost the ability to safely _free_ the reference.

It is on the programmer to keep the references unique throughout its useful life.
*)
