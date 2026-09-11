(* 
Write `incr_state : unit state` that increments the state by 1 and produces `()`. 
Use `get` and `set`. (This is the bare state monad, before the functor packaging.)
*)
type 'a state = int -> 'a * int

let return x : 'a state = fun s -> (x, s)

let bind (m : 'a state) (f : 'a -> 'b state) : 'b state =
 fun s ->
  let a, s' = m s in
  (f a) s'

let ( let* ) = bind
let get : int state = fun s -> (s, s)
let set new_s : unit state = fun _ -> ((), new_s)
let run (m : 'a state) (s : int) : 'a * int = m s

let incr_state : unit state =
  let* s = get in
  set (s + 1)
