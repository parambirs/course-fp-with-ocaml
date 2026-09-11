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

(* 
The state is always _some_ fixed type, but which type depends on the program:
an `int` counter here, a record elsewhere. That is exactly what functors are for.
We write the implementation once, parameterised by a module that supplies the
state type:
*)
module State (S : sig
  type t
end) : STATE_MONAD with type state = S.t = struct
  type state = S.t
  type 'a t = state -> 'a * state

  let return x = fun s -> (x, s)
  let bind m f =
    fun s ->
      let a, s' = m s in
      (f a) s'
  let get = fun s -> (s, s)
  let set s' = fun _ -> ((), s')
  let run m s = m s
end

(* 
The result signature `STATE_MONAD with type state = S.t` keeps `state` visible
(callers know it is `int`, say) while leaving `'a t` abstract, just as `Map.Make`
exposed `key` but hid the tree.

That abstraction is the point: outside the functor the representation 
`state -> 'a * state` is invisible, and the only handles on the state are `get`
and `set`.
*)
