(* Which of the following are pure functions? 
Pureness requires **both** deterministic output _and_ no observable effects.
*)

let f x = x + 1
(* this is pure *)

let f x = Random.int x
(* returns a different value each time (depends on hidden RNG state) *)

let counter = ref 0 in let f () = incr counter; !counter
(* reads and writes a `ref`, which is hidden state *)

let f x = print_endline (string_of_int x); x
(* produces an observable I/O effect: the moment you replace the call with the
return value, the side effect (writing to stdout) goes away, so the program
changes. *)
