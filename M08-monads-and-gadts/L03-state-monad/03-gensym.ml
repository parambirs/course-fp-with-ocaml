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
A `gensym` hands out a fresh symbol each time it is called: `x_1`, `x_2`, `x-3`.
The `state` parks "the next number to use". We instantiate `State` at `int`, 
`open` the result so `get`, `set`, `return`, and `run` are in scope, and bind
`let*` to `bind`:
*)
module IntState = State (struct
  type t = int
end)
open IntState

let ( let* ) = bind

let gensym prefix : string t =
  let* n = get in
  let* () = set (n + 1) in
  return (prefix ^ "_" ^ string_of_int n)
(*=> val gensym : string -> string IntState.t = <fun> *)

let program = 
  let* a = gensym "x" in
  let* b = gensym "x" in
  let* c = gensym "y" in
  return (a, b, c)
(*=> val program : (string * string * string) IntState.t = <abstr> *)

let _ = run program 1
(*=> - : (string * string * string) * IntState.state = (("x_1", "x_2", "y_3"), 4) *)

(* 
State starts at 1, ends at 4. The _user-facing code never mentions the counter_,
and it could not, since `'a t` is abstract. The state is implicit in the `let*`
plumbing, threaded by `bind`. And `gensym` is itself the domain helper that
hides `get` and `set`: callers write `gensym "x"`, never `get` or `set` directly.

Wrapping the raw state operations in a meaningfully named function (`gensym`,
`next_token`, `read_byte`) is the usual way to use the monad.
*)
