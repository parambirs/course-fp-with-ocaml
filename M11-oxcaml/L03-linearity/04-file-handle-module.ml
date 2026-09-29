(* 
A file-handle module
--------------------

A small module that manages file handles, with the type system enforcing the
"open-read*-close" protocol. This uses an __in-memory mock__ as the backing of
`Handle`. In production you would back the same signature with `Unix.openfile`/
`Unix.read`/`Unix.close`, and the I/O code would do real work. The linearity
guarantees are entirely independent of the backing.
*)
module type Handle = sig
  type t

  val open_ : string -> t @ once
  (** [open_ filename] opens a file and returns a once-usable handle. *)

  val read : t @ once -> int -> string * t @ once
  (** [read t n] reads [n] bytes from [t] and returns the data
      and a fresh once-usable handle. *)

  val close : t @ once -> unit
  (** [close t] closes [t]. The handle is consumed. *)
end

module Handle : Handle = struct
  type t = { mutable buf : string; mutable pos : int }

  let open_ _path =
    (* In production: Unix.openfile path [...] mode and store the
       fd. Here: an empty in-memory buffer. *)
    { buf = ""; pos = 0 }

  let read t n =
    (* In production: Unix.read t.fd buf 0 n and copy.
       Here: safely substring whatever the buffer holds. *)
    let avail = String.length t.buf - t.pos in
    let take = if n < avail then n else avail in
    let s = if take <= 0 then "" else String.sub t.buf t.pos take in
    t.pos <- t.pos + take;
    s, t

  let close _t =
    (* In production: Unix.close t.fd. Here: nothing to release. *)
    ()
end

(* 
- `open_` produces a `once` handle. The caller will use it at most once.
- `read` consumes a `once` handle and returns a _fresh_ `once` handle. This is
  the ownership-chain shape from the uniqueness lecture: threading the handle
  through each operation lets you call `read` many times in sequence, each call
  consuming its handle and producing the next.
- `close` consumes the `once` handle without returning a new one. After `close`,
  there is no live handle to the file.

OxCaml's mode checking is structural, not type-level: the compiler reads the
implementation in light of the declared signature and verifies each function
respects linearity. The mode bookkeeping is in the _checker_, not in the 
runtime.
*)

(* 
A correct client looks like this:
*)
let read_two () =
  let t = Handle.open_ "data.txt" in
  let s1, t = Handle.read t 100 in
  let s2, t = Handle.read t 100 in
  Handle.close t;
  s1, s2

(* 
This is _exactly_ the same shape as the `Unique_ref` example in the previous
lecture. The shape is generic: any linear/unique resource API ends up looking
like an ownership chain. The _meaning_ differs (linearity tracks future use,
uniqueness tracks past aliasing), but the _programming model_ is the same.
*)
