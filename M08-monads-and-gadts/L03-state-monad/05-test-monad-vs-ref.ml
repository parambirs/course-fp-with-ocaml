(* 
The state monad version:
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

module IntState = State (struct
  type t = int
end)
open IntState

let ( let* ) = bind

let gensym prefix : string t =
  let* n = get in
  let* () = set (n + 1) in
  return (prefix ^ "_" ^ string_of_int n)

(* 
The `ref` version:
*)
let counter = ref 1

let gensym_ref prefix =
  let n = !counter in
  counter := n + 1;
  prefix ^ "_" ^ string_of_int n

(* 
The "tests cannot reset" point is worth seeing concretely. Take two tests, one
that increments once and one that increments twice, each meant to start from `0`.
In the state monad each test is just a value we `run` from a fresh `0`, so they
cannot interfere:
*)
let incr =
  let* n = get in
  set (n + 1)
let test1 = incr  (* 1 increment *)
let test2 =
  let* () = incr in
  incr  (* 2 increments *)

let _ = run test1 0
(*=> - : unit * IntState.state = ((), 1) *)

let _ = run test2 0
(*=> - : unit * IntState.state = ((), 2) *)

(* 
`run prog 0` supplies the initial state, so every test starts at `0`.
Order-independent and repeatable: `test2` is `2` whether or not `test1` ran first.
*)

(* 
The shared `ref` version has no such reset. Both tests read and write the _same_
global cell, so the second test's result depends on whether the first one ran:
*)
let counter = ref 0
let incr_ref () =
  counter := !counter + 1;
  !counter
let test1_ref () = incr_ref ()  (* wants 1 *)
let test2_ref () =
  let _ = incr_ref () in
  incr_ref ()   (* wants 2 *)

let _ = test1_ref ()
(*=> - : int = 1 *)

let _ = test2_ref ()  (* = 3, not 2: counter was never reset to 0 *)
(*=> - : int = 3 *)

(* 
The fix is a manual `counter := 0` between tests; the state monad never needs
it, because `run` takes the start as an argument.
*)

(* 
Pick by scale: a one-off counter, use `ref`; a whole module of state-threading
computations, the monad pays off (state in the type, local reasoning per step);
parallel code, the monad is safer but more painful. Ask whether you want the
state to be a _value_ (visible in types, threaded by monad) or a _side effect_
(invisible, mutated in place). Both are legitimate.

The same `State` functor, instantiated at a different state type, becomes a
different tool: a PRNG (state is the seed), a parser (state is the unread input),
a type checker (state is the environment plus a fresh-variable counter). 

The interface, `return`, `bind`, `let*`, `get`, `set`, `run`, never changes; 
only `state` varies, which is exactly why it is a functor.
*)
