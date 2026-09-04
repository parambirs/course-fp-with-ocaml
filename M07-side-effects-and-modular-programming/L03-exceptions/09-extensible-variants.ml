(* 
Internally, all exception constructors share a single type, `exn`. Every
`exception` declaration adds a new constructor to *that* type. This is unusual:
most OCaml variants are _closed_ (the set of constructors is fixed at the
declaration). `exn` is one of the few _extensible_ variants in the language,
because libraries throughout the program need to add their own exception
constructors.

The desugaring is visible if you ask for it. `exception NAME of ...` is exactly
`type exn += NAME of ...`:
*)

(* the sugar we have been using *)
exception My_error of string

(* the desugared form: extend an existing extensible variant *)
type exn += My_other_error of string

(* both flow through raise/try ... with identically *)
let _ =
  try raise (My_error "via the sugar")
  with My_error s -> s
(*=> - : string = "via the sugar" *)

let _ =
  try raise (My_other_error "via type exn +=")
  with My_other_error s -> s
(*=> - : string = "via type exn +=" *)
