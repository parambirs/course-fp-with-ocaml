(* 
An interval type stores a record `{ lo : int; hi : int }` with the representation 
invariant `lo <= hi`. Write `rep_ok : interval -> interval` in the CS3110 style: 
return the argument unchanged when the invariant holds, raise `Failure` (with 
any message) when it does not.
*)
type interval = { lo : int; hi : int }

(* RI: lo <= hi *)
let rep_ok (i : interval) : interval =
  if i.lo <= i.hi then i
  else failwith "requires lo <= hi"

(* reference solution *)
let rep_ok (i : interval) : interval =
  if i.lo <= i.hi then i
  else failwith "RI violated: lo > hi"
