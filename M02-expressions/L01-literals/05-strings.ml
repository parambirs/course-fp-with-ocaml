(* 
Strings in OCaml are sequences of bytes, written between double quotes. 

They are _immutable_: once you have built a string, you cannot modify a byte of 
it without explicitly converting through the related type `bytes`. Most code
never needs to do that, and so treats strings as values, like integers: you build
new ones from old ones rather than mutating them in place.

OCaml's `string` does not know about Unicode code points, or about encoding in
general. If your string contains the bytes that encode "café" in UTF-8, then
`String.length` reports 5 (the three ASCII letters plus the two bytes that encode
the accended "é"), not 4. For Unicode-aware work the standard library is not
enough; you reach for an external library like `uutf` or `uucp`.
*)

(* 
String literals 
---------------
*)
let hello = "hello"
(*=> val hello : string = "hello" *)

let empty = ""
(*=> val empty : string = "" *)

let multi = "first line\nsecond line"
(*=> val multi : string = "first line\nsecond line" *)

let quote = "she said \"hi\""
(*=> val quote : string = "she said \"hi\"" *)

let path = "C:\\Users\\kc"
(*=> val path : string = "C:\\Users\\kc" *)

(* 
Escape sequences (same as C):
\n 		newline
\t 		tab
\\ 		backslash
\" 		quote"
\NNN	decimal byte
\xHH	hex byte
*)

(* 
String concatenation: ^
-----------------------
*)
let s = "first" ^ " " ^ "second"
(*=> val s : string = "first second" *)

(* 
If you want to build up a string from many pieces, the standard library has
`String.concat`, which takes a separator and a list of pieces and is much 
faster for many small parts.

`String` is the stdlib module for string functions.
*)
let _ = String.concat ", " ["first"; "second"; "third"];;
(*=> - : string = "first, second, third" *)

(* 
String length and substrings
----------------------------
*)
let _ = String.length "OCaml"
(*=> - : int = 5 *)

(* String.sub s start len - returns the substring of `s` of length `len` starting 
at position `start` 
Out-of-bounds `(start + len > String.length s)` raises an exception, `Invalid_argument`.
*)
let _ = String.sub "Functional programming" 0 10
(*=> - : string = "Functional" *)

(* 
The standard library has many other string functions (`String.concat`, `String.trim`,
`String.split_on_char`, `String.uppercase_ascii`, `String.get` for single-character
access, ...)
*)
