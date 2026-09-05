(* 
The simplest way to define a module is right at the toplevel, with 
`module Name = struct ... end`.
*)
module Greet = struct
  let hello name = "hello, " ^ name
  let goodbye name = "goodbye, " ^ name
end
(*=> 
module Greet :
  sig val hello : string -> string val goodbye : string -> string end *)

let _ = Greet.hello "world"
(*=> - : string = "hello, world" *)

let _ = Greet.goodbye "world"
(*=> - : string = "goodbye, world" *)

(* 
The shape is consistent throughout the language:
`module Name = struct ... end` is to modules what
`let name = ...` is to values.

You bind a _name_ (`Greet`) to a _value_ (the structure between `struct` and `end`).

Inside the structure, you write top-level definitions exactly as you would in
a `.ml` file. Outside, you refer to those definitions with the dot notation
`Greet.hello`, `Greet.goodbye`.
*)

(* 
A module name must start with an uppercase letter. The convention is `CamelCase`
(or `Snake_case` with the first letter capitalised, as in `Pretty_printer`).
This is unlike value names, which start with lowercase.

The capitalisation distinction is enforced by the syntax: `Greet.hello` is
unambiguous because the compiler knows `Greet` is a module reference (uppercase)
and `hello` is a value inside it (lowercase).
*)
