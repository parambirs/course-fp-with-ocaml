module type Handle = sig
  type t
  val open_ : string -> t @ once
  val read : t @ once -> int -> string * t @ once
  val close : t @ once -> unit
end

module Handle : Handle = struct
  type t = { mutable buf : string; mutable pos : int }

  let open_ _path =
    { buf = ""; pos = 0 }

  let read t n =
    let avail = String.length t.buf - t.pos in
    let take = if n < avail then n else avail in
    let s = if take <= 0 then "" else String.sub t.buf t.pos take in
    t.pos <- t.pos + take;
    s, t

  let close _t = ()
end

(* 
The capture rule applies to `once` captures just as it does to `unique` ones.
A closure that captures the once-handle has the handle's single use built into 
it:

The closure captures a once-handle and is itself forced to mode `once`, so a
second call fails to type-check.
*)
let use_it () =
  let t = Handle.open_ "data.txt" in
  let f = fun () -> Handle.close t in
  f ();
  f ()  (* type error: f is once, already used *)

(* 
`f` captures a `once` handle, so `f` is `once`; the second call is rejected.
The rule keeps you from sneaking a once-resource through an ordinary function
value.
*)
