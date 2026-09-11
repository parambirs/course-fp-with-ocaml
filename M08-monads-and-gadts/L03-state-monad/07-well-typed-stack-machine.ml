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
We want a stack machine where the _type_ tracks the shape of the stack, so that
`add` can run only when there really are two `int`s on top, and a malformed
program is rejected by the compiler instead of crashing at runtime. We get this
directly from the `PState` monad: take the _state to be the stack itself_, and
each instruction becomes a `PState.t` whose `'pre` and `'post` indices record
how it reshapes the stack.
*)

let push (x : 'a) : ('s, 'a * 's, unit) PState.t =
  let* s = get in
  set (x, s)

let add : (int * (int * 's), int * 's, unit) PState.t =
  let* x, (y, s) = get in
  set (x + y, s)

(* 
`push x` always succeeds: any stack accepts a value on top. `add` is fussier:
its type `int * (int * 's)` demands at least two `int`s on top.
*)

(* 
One piece of fine print about that `'s`. `push` is a function, but `add` is a
`bind` application, so the value restriction leaves its `'s` only _weakly_
polymorphic. If one session reused `add` at two different stack-tail types, 
OCaml would complain at the second use. The fix is the usual one, making it a
function: `let add () = ...`, applied as `add ()` (the same applies to any
instruction defined this way).
*)

(* A well-typed program *)
let prog =
  let* () = push 4 in
  let* () = push 5 in
  add

let _ = run prog ()
(*=> - : unit * (int * unit) = ((), (9, ())) *)

(* 
Push a `bool` instead, and `add` can no longer apply. The mismatch is a _compile_
error, not a runtime one:
*)
let bad_prog =
  let* () = push 4 in
  let* () = push true in  (* stack: bool * (int * unit) *)
  add               (* add wants int * (int * 's) *)
(*=> 
Error: The value add has type (int * (int * unit), int * unit, unit) PState.t
       but an expression was expected of type (bool * 'a, 'b, 'c) PState.t
       Type int is not compatible with type bool *)

(* 
This is the payoff. "A stack machine that needs two ints on top to add" is a 
constraint that lives in the _type_ of the operation, and the compiler enforces
it before any code runs.
*)

(* 
This is not a toy. It is essentially how **WebAssembly** bytecode is typed. A
Wasm module is _validated_ before it runs by tracking the types on the operand
stack, instruction by instruction.
  - `i32.add : [i32 i32] -> [i32]`: exactly our `add`'s type
  - Our `'pre`/`'post` _are_ the operand-stack type before/after a step.

The same shape turns up in session types (a client cannot `send` before it
`connect`s) and in typed builders.
*)