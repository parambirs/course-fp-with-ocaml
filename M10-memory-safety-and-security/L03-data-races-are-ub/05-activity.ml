(* 
Rewrite the counter to use an atomic. Write `add_n : int Atomic.t -> int -> unit` 
that increments the atomic `n` times with `Atomic.incr`. (Two domains calling it 
concurrently would then not lose updates; here we just check it counts.)
*)

let counter = Atomic.make 0

let add_n c n =
  for _ = 1 to n do
    Atomic.incr c
  done
