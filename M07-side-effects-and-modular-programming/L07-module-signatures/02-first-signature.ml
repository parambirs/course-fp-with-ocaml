(* 
A signature is a `sig ... end` block listing values and their types. Module
type names conventionally begin with an uppercase letter; many codebases (and
most textbooks) use ALL CAPS for the name, others use ordinary CamelCase. We'll
use ALL CAPS in this lecture because it keeps the signature visually distinct
from modules; pick whichever your codebase already uses.
*)
module type COUNTER = sig
  val next : unit -> int
  val reset : unit -> unit
end
(*=> module type COUNTER = sig val next : unit -> int val reset : unit -> unit end *)

(* 
By itself this declaration creates no module: it is just a _description_.
*)
