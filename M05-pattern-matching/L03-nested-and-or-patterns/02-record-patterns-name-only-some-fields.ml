(* 
Often you do not want to match on values at all; you just want to *bind* the fields
you need and ignore the rest. 

The shorthand form drops the `=` and use just the field name:
*)
type user = { name : string; age : int; admin : bool }

let summary { name; age } = 
	Printf.sprintf "%s, age %d" name age
(*=> val summary : user -> string = <fun> *)

let _ = summary { name = "Alice"; age = 30; admin = true }
(*=> - : string = "Alice, age 30" *)

(* 
`{ name; age; _ }` does three things at once: it matches any `user` record (the
type is inferred from the field names), binds `name` and `age` locally, and the
trailing `_` says "there are other fields; I am ignoring them on purpose".

Without the trailing `_`, OCaml warns:
	Warning 9 [missing-record-field-pattern]: the following labels
	are not bound in this record pattern: admin

This warning is worth keeping on: when the record gains a new field later, every
existing pattern lights up so you decide case-by-case whether the new field
matters. With `_`, you opt out of that warning for *this* pattern, saying "I have
seen the new field, and I do not need to update this site."

The shorthand `{ name; age }` (no equals sign) is the everyday form. The longer
`{ name = name; age = age }` is equivalent but verbose. Use the short form unless
you want to rename a field locally.
*)

