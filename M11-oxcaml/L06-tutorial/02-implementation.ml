module type Handle = sig
  type t
  val with_handle : string -> (t @ local -> 'a) @ once -> 'a
  val read : t @ local -> int -> string
  val write : t @ local -> string -> unit
end

(* 
The implementation
------------------

The implementation is a _sealed_ module: `open_` and `close` exist inside, but
the signature ascription hides them, so no client can name them. The backing is
an **in-memory mock**. In production they would be `Unix.openfile` and 
`Unix.close`.
*)
module Handle : Handle = struct
  type t = { mutable buf : Bytes.t; mutable pos : int }
  let open_ _path = print_endline "[open]";
    { buf = Bytes.create 0; pos = 0 }     (* prod: Unix.openfile *)
  let close _t = print_endline "[close]"  (* prod: Unix.close *)
  let with_handle path f =
    let t = open_ path in
    match f t with
    | result -> close t; result
    | exception e -> close t; raise e
  let read (t @ local) n =                (* prod: Unix.read *)
    let avail = Bytes.length t.buf - t.pos in
    let take = if n < avail then n else avail in
    let s = if take <= 0 then "" else Bytes.sub_string t.buf t.pos take in
    t.pos <- t.pos + take;
    s
  let write (t @ local) s =               (* prod: Unix.write *)
    t.buf <- Bytes.cat t.buf (Bytes.of_string s)
end

(* 
The handle record is created as an ordinary global value inside `with_handle`
and _coerces_ to `local` when passed to `f` (`global ⊑ local`): the implementation
keeps full rights, the callback gets restricted ones.
*)
