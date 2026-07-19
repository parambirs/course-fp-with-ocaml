"hello, " ^ "world"
(*=> - : string = "hello, world" *)

(* The concatenation operator is `^`, not `+`. Same logic as for numeric operators: 
each operator has one meaning, and string concatenation is a different operation 
from numeric addition, so it gets a different operator. *)

(* `String.length` returns the number of bytes (which equals the number of characters
for ASCII text, but not for multibyte UTF-8 sequences.) *)
String.length "OCaml"
(*=> - : int = 5 *)

(* The `String` module is the standard library's collection of string operations:
`String.length`, `String.get`, `String.sub`, `String.concat`, and so on. *)

(* A note on Unicode: OCaml's `string` is byte-oriented, not codepoint-oriented.
`String.length "café"` (where é is the UTF-8 two-byte sequence) returns `5`, 
not `4`. For Unicode-aware string processing, you reach for an external library
like uutf for parsing, uucp for character properties, or Camomile for older
codebases. *)