(* 
Problem 7: a linear file handle

This `Handle` enforces a _linear_ protocol with the `@ once` mode: each operation 
consumes the handle and hands back a fresh one, and `close` consumes it for good. 
*)
module Handle : sig
  type t
  val open_ : string -> t @ once
  val write : t @ once -> string -> t @ once
  val read  : t @ once -> string * t @ once
  val close : t @ once -> unit
end = struct
  type t = { mutable buf : string }
  let open_ _ = { buf = "" }
  let write t s = t.buf <- s; t
  let read t = (t.buf, t)
  let close _ = ()
end

(* 
Complete `echo` so that it opens a handle, writes `"hello"`, reads it back, 
closes the handle, and returns what it read. You must thread the fresh handle 
returned by each step into the next.
*)
let echo () : string =
  let h = Handle.open_ "test.txt" in
  let h = Handle.write h "hello" in
  let s, h = Handle.read h in
  Handle.close h;
  s
