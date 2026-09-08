(*
Problem 7: a sliding-window maximum
-----------------------------------
 
Implement a fixed-size _window_ that remembers the last `k` values pushed into 
it and can report their maximum. Using

    type window = { buf : int array; mutable count : int; size : int }

implement:

    make_window : int -> window
    add         : window -> int -> unit
    current_max : window -> int

`make_window k` makes a window of capacity `k`. `add w x` records `x` (overwriting 
the oldest value once more than `k` have been added). `current_max w` returns 
the largest of the values currently in the window (the last `min count k` added).
*)

(* 
Implement the window with a _ring buffer_: an array of `size k` indexed by 
`count mod k`, so the oldest value is overwritten automatically.
*)
type window = {
  buf : int array;
  mutable count : int;
  size : int;
}

let make_window k = { buf = Array.make k min_int; count = 0; size = k }
(*=> val make_window : int -> window = <fun> *)

let add w x = 
  w.buf.(w.count mod w.size) <- x;
  w.count <- w.count + 1
(*=> val add : window -> int -> unit = <fun> *)

let current_max w = 
  let res = ref min_int in
  for i = 0 to (min w.count w.size) - 1 do
    res := max !res w.buf.(i)
  done;
  !res
(*=> val current_max : window -> int = <fun> *)
