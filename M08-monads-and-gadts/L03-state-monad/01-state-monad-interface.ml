(* 
This lecture builds a canonical monad, the _state monad_, which threads a piece
of _ambient state_ through a chain of steps: each step receives the current
state and returns a new one, with no mutation. We write it once as a functor
parameterised by the state type, behind an interface `STATE_MONAD`.

We saw in the previous lecture that every monad implements one `MONAD` interface.
The state monad needs two operations beyond `return` and `bind`, so its
interface _extends_ `MONAD`:
*)
module type MONAD = sig
  type 'a t

  val return : 'a -> 'a t
  val bind : 'a t -> ('a -> 'b t) -> 'b t
end

module type STATE_MONAD = sig
  type state

  include MONAD   (* type 'a t, return, bind *)

  val get : state t   (* read the state *)
  val set : state -> unit t   (* overwrite the state *)
  val run : 'a t -> state -> 'a * state
end
