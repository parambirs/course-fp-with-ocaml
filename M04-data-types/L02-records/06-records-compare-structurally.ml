(* 
Records support the structural equality operator `=`. Two records are equal if
and only if all their corresponding fields are equal.
*)
type point = { x : float; y : float }

let p1 = { x = 1.0; y = 2.0 }
let p2 = { x = 1.0; y = 2.0 }

let _ = p1 = p2
(*=> - : bool = true *)

(* 
This is the same `=` we have been using for ints and strings throughout. 

Contrast Java, where `==` is reference equality (almost always not what you want)
and you have to write `.equals()`, taking care to make it consistent with 
`hashCode()`. 

Contrast C, where struct equality is, on most compilers, simply not defined (or, 
worse, compares the entire memory block including padding bytes). OCaml's `=` 
does the right thing on records and gives you correct equality "for free".
*)
