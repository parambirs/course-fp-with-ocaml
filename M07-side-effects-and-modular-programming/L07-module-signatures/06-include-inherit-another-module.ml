(* 
Sometimes you want a module that is "another module plus some extras". The
`include` keyword brings everything from one module into another.
*)
module Greet = struct
  let hello name = "hello, " ^ name
end
(*=> module Greet : sig val hello : string -> string end *)

module Greet_extended = struct
  include Greet

  let shout name = String.uppercase_ascii (hello name)
end
(*=> 
module Greet_extended :
  sig val hello : string -> string val shout : string -> string end *)

let _ = Greet_extended.hello "alice"
(*=> - : string = "hello, alice" *)

let _ = Greet_extended.shout "alice"
(*=> - : string = "HELLO, ALICE" *)

(* 
`include Greet` copies all of `Greet`'s definitions into `Greet_extended` as if
they had been written there directly.

Inside the body of `shout`, the name `hello` is in scope (unprefixed) because
`include` brought it in.
*)

(* 
`include` is the OCaml moral equivalent of inheritance, but it operates 
structurally rather than by class hierarchy. It is commonly used to _extend_
a stdlib module with your own helpers (`include List` followed by your own
list utilities, say) or to layer modules where one is "everything in A plus
a bit more".

The distinction with `open`:
`open M` brings `M`'s names into the local scope _temporarily_, but the names
are not part of any new module. `include M` makes the names part of the 
_enclosing_ module, visible to anyone who later refers to that enclosing module.
*)
