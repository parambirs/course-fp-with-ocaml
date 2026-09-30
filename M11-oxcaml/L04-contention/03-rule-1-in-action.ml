(* 
Rule 1: if a value is contended, you cannot read or write its mutable fields
*)

type mood = Happy | Neutral | Sad
type thing = { price : float; mutable mood : mood }

(* 
Reading the immutable `price` field from a contended `thing` is fine: nobody can
be racing the read, because the field is not mutable.
*)
let price_contended (t @ contended) = t.price

(* 
Writing the mutable `mood` field is rejected:
*)
let cheer_up_contended (t @ contended) = t.mood <- Happy
(*=> 
17 | let cheer_up_contended (t @ contended) = t.mood <- Happy
                                              ^
Error: This value is "contended"
       but is expected to be "corrupted" or "uncontended"
         because its mutable field "mood" is being written. *)

(* 
And, the surprising one, _reading_ the mutable field is also rejected:
*)
let read_mood_contended (t @ contended) = t.mood
(*=> 
28 | let read_mood_contended (t @ contended) = t.mood
                                               ^
Error: This value is "contended"
       but is expected to be "shared" or "uncontended"
         because its mutable field "mood" is being read. *)

(* 
The error is the type system encoding ingredient 3 of a race. The read of a
mutable field on a contended value is exactly where the racy read goes; the 
compiler refuses to let it through.

If you remove the `@ contended` annotation, the value defaults to `uncontended`
and everything compiles as in regular OCaml.
*)
