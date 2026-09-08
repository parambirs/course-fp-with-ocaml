(*
Problem 6: a growable array
---------------------------
 
A fixed-size array cannot grow. A _growable_ array (OCaml's `Buffer` for ints, 
or Java's `ArrayList`, or Rust's `Vec`) wraps a backing array plus a length, and 
_doubles_ the backing array when it fills up. Using the record type

    type t = { mutable data : int array; mutable len : int }

implement:

    create : unit -> t
    length : t -> int
    get    : t -> int -> int
    push   : t -> int -> unit

`create ()` starts empty (with some small backing capacity). `push t x` appends 
`x`, growing the backing array if it is full. `get t i` returns the `i`th pushed 
element; `length t` the number of elements pushed.
*)

type t = { mutable data : int array; mutable len : int }

let create () = { data = Array.make 8 0; len = 0 }
(*=> val create : unit -> t = <fun> *)

let length t = t.len
(*=> val length : t -> int = <fun> *)

let get t i = t.data.(i)
(*=> val get : t -> int -> int = <fun> *)

let push t x = 
  if t.len >= Array.length t.data then begin
    let new_data = Array.make (t.len * 2) 0 in
    for i = 0 to t.len - 1 do
      new_data.(i) <- t.data.(i)
    done;
    t.data <- new_data
  end;
  t.data.(t.len) <- x;
  t.len <- t.len + 1;
(*=> val push : t -> int -> unit = <fun> *)
