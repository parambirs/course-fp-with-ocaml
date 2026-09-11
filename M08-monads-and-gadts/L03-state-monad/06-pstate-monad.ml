(* 
The `State` functor fixes _one_ state type for the whole computation: `IntState`
threads an `int` from start to finish, and `'a t` is `int -> 'a * int` throughout.
But sometimes the state's type should change between steps.

Imagine a small stack machine: `push 5` turns a stack of shape `'s` into one of
shape `int * 's`; `add` turns `int * (int * 's)` into `int * 's`. The state's
_type_ is the running shape of the stack. 

The fix is to give the carrier _two_ state indices, a `'pre` and a `'post`, and
bundle the result behind its own interface.
*)
module type PSTATE_MONAD = sig
  type ('pre, 'post, 'a) t

  val return : 'a -> ('s, 's, 'a) t

  val bind : 
    ('p, 'q, 'a) t -> 
    ('a -> ('q, 'r, 'b) t) -> 
    ('p, 'r, 'b) t

  val get : ('s, 's, 's) t
  val set : 'post -> ('pre, 'post, unit) t
  val run : ('pre, 'post, 'a) t -> 'pre -> 'a * 'post
end
(* 
Read `bind`'s indices the way you would a relay race: the first step carries the
state from `'p` to `'q`, hands the baton to the continuation, which carries it 
from `'q` to `'r`, and the composite runs from `'p` to `'r`. The middle type `'q` 
has to match exactly, and that handover check is what will let the compiler chain 
preconditions step by step.
*)

(* 
The implementation is a plain module, not a functor: there is no single state
type to parameterise over, since the type changes per operation.
*)
module PState : PSTATE_MONAD = struct
  type ('pre, 'post, 'a) t = 'pre -> 'a * 'post

  let return x = fun s -> (x, s)
  let bind m f =
    fun s ->
      let a, s' = m s in
      (f a) s'
  let get = fun s -> (s, s)
  let set s' = fun _ -> ((), s')
  let run m s = m s
end

open PState

let ( let* ) = bind

(* 
- Same bodies as `State`'s `get`/`set`/`return`/`bind`; only the _types_ are 
  richer.
- Carrier abstract again (`: PSTATE_MONAD`): the only way to touch the state is
  `get`/`set`.
*)
