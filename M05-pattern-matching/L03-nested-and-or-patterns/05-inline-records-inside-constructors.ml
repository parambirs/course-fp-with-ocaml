(* 
Since OCaml 4.03, a constructor's payload can be a record declared inline. This
is the cleanest way to make a payload's fields self-documenting, and the pattern
destructures the record exactly like any other record pattern:
*)
type event =
	| Click of { x : int; y : int }
	| Key of char
	| Quit

let describe = function
	| Click { x; y } -> Printf.sprintf "click at (%d, %d)" x y
	| Key c -> Printf.sprintf "key: %c" c
	| Quit -> "quit"
(*=> val describe : event -> string = <fun> *)

let _ = describe (Click { x = 100; y = 200 })
(*=> - : string = "click at (100, 200)" *)

let _ = describe (Key 'q')
(*=> - : string = "key: q" *)

let _ = describe Quit
(*=> - : string = "quit" *)

(* 
`Click of { x : int; y : int }` is an inline record payload. You do not need to
declare a separate `type click = ...` and use `Click of click`; the record is
part of the constructor's definition.

A small caveat: a value of type `event` cannot have a value of type "click record"
lifted out separately. The inline record exists only as the payload of `Click`.
If you want to share the record shape between constructors, define it as a named
record type instead. 
*)
