(* 
Extend the stack machine with `dup`, which duplicates the top of the stack: it 
takes an `'a * 's` state and produces an `'a * ('a * 's)` state. Then write a 
program that pushes 7, dups, and adds (top becomes 14). Do not use a `ref`; 
thread the state with `let*`.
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

let push (x : 'a) : ('s, 'a * 's, unit) PState.t =
  let* s = get in
  set (x, s)

let add : (int * (int * 's), int * 's, unit) PState.t =
  let* x, (y, s) = get in
  set (x + y, s)

let dup : ('a * 's, 'a * ('a * 's), unit) PState.t =
  let* (x, s) = get in
  push x

let prog =
  let* () = push 7 in
  let* () = dup in
  add

let _ = run prog ()
(*=> - : unit * (int * unit) = ((), (14, ())) *)

(* reference solution *)
let dup : ('a * 's, 'a * ('a * 's), unit) PState.t =
  let* x, s = get in
  set (x, (x, s))
