(* 
The signature
*)
module type Handle = sig
  type t
  val with_handle : string -> (t @ local -> 'a) @ once -> 'a
  val read : t @ local -> int -> string
  val write : t @ local -> string -> unit
end

(* 
- `with_handle path f` is the only way in. It opens the file, runs `f` on the
  fresh handle, closes the file, and returns whatever `f` returned. There is no
  `open_` and no `close` for the client to misuse: the bracket owns both ends.
- The callback receives the handle at `t @ local`: the handle belongs to the
  callback's region and cannot leave it. Locality is what turns "please don't
  keep the handle" into a compile-time fact.
- `read` and `write` accept the handle at `@ local`, so they can be called
  freely _inside_ the bracket; their results (`string`, `unit`) are ordinary
  global values that may flow out.
- The callback itself is `@once`: the bracket promises to run it at most one
  time. 
*)
